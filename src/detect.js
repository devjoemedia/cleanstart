import fs from 'node:fs'
import path from 'node:path'

// Every supported framework: the dependency that identifies it and whether it renders to the web, native or is an API.
export const FRAMEWORKS = {
  next: { label: 'Next.js', dep: 'next', platform: 'web' },
  tanstack: { label: 'TanStack Start', dep: '@tanstack/react-start', platform: 'web' },
  expo: { label: 'Expo (React Native)', dep: 'expo', platform: 'native' },
  nest: { label: 'NestJS', dep: '@nestjs/core', platform: 'server' },
  express: { label: 'Express', dep: 'express', platform: 'server' },
  flutter: { label: 'Flutter', dep: 'flutter', platform: 'flutter' },
}

// Reads the target project and works out its framework (null if unknown) and package manager.
export function readProject(cwd) {
  const pkgPath = path.join(cwd, 'package.json')
  const pubspec = readPubspec(path.join(cwd, 'pubspec.yaml'))
  const pkg = fs.existsSync(pkgPath) ? JSON.parse(fs.readFileSync(pkgPath, 'utf8')) : null
  if (!pkg && !pubspec) {
    throw new Error(
      `No package.json or pubspec.yaml in ${cwd}. Run cleanstart inside a Next.js, TanStack Start, Expo, NestJS, Express or Flutter project.`,
    )
  }
  const deps = { ...pkg?.dependencies, ...pkg?.devDependencies }
  let detected = Object.keys(FRAMEWORKS).filter((key) => usesFramework({ deps, pubspec }, key))
  // NestJS runs on Express, so a Nest project that lists express directly is still Nest.
  if (detected.includes('nest')) detected = detected.filter((key) => key !== 'express')
  return { pkg, pubspec, deps, detected, ...detectPackageManager(cwd), name: pkg?.name ?? pubspec?.name ?? path.basename(cwd) }
}

// Flutter is declared in pubspec.yaml; every other framework is in package.json.
export function usesFramework({ deps, pubspec }, key) {
  const { dep } = FRAMEWORKS[key]
  return key === 'flutter' ? Boolean(pubspec?.deps.has(dep)) : Boolean(deps[dep])
}

// Reads the package name and dependency names from a pubspec; null when there is no file.
function readPubspec(file) {
  if (!fs.existsSync(file)) return null
  const deps = new Set()
  let name
  let section = ''
  let depth = null // indent of the dependency names, so nested keys like sdk: are skipped
  for (const line of fs.readFileSync(file, 'utf8').split(/\r?\n/)) {
    const key = /^(\s*)["']?(\w+)["']?\s*:\s*(.*)$/.exec(line)
    if (!key) continue
    const [, indent, word, value] = key
    if (!indent) {
      section = word
      depth = null
      if (word === 'name') name = value.replace(/\s+#.*$/, '').replace(/["']/g, '').trim()
    } else if (section === 'dependencies') {
      depth ??= indent.length
      if (indent.length === depth) deps.add(word)
    }
  }
  return { name, deps }
}

// Finds where source files and routes live for the chosen framework.
export function resolveLayout(cwd, framework, deps) {
  const has = (rel) => fs.existsSync(path.join(cwd, rel))

  if (framework === 'tanstack' || framework === 'express') return { srcDir: 'src', appDir: null }

  if (framework === 'flutter') {
    if (!has('lib')) throw new Error('Expected a Flutter source folder at lib/.')
    return { srcDir: 'lib', appDir: null }
  }

  if (framework === 'nest') {
    if (!has('src/main.ts')) throw new Error('Expected a NestJS entry file at src/main.ts.')
    return { srcDir: 'src', appDir: null }
  }

  if (framework === 'next') {
    const srcDir = has('src') ? 'src' : '.'
    const appDir = path.join(srcDir, 'app')
    if (!has(appDir)) throw new Error(`Expected a Next.js App Router folder at ${appDir}/. The Pages Router is not supported.`)
    return { srcDir, appDir }
  }

  // Expo Router reads routes from src/app when it exists, otherwise from app/ at the root.
  if (!deps['expo-router']) {
    throw new Error('cleanstart needs Expo Router. Install it first: npx expo install expo-router')
  }
  const srcDir = has('src/app') ? 'src' : '.'
  const appDir = path.join(srcDir, 'app')
  if (!has(appDir)) throw new Error(`Expected an Expo Router folder at ${appDir}/.`)
  return { srcDir, appDir }
}

// Uses the lockfile when there is one, otherwise the package manager that launched cleanstart.
function detectPackageManager(cwd) {
  const lockfiles = { pnpm: ['pnpm-lock.yaml'], yarn: ['yarn.lock'], bun: ['bun.lock', 'bun.lockb'], npm: ['package-lock.json'] }
  for (const [pm, files] of Object.entries(lockfiles)) {
    const lockfile = files.find((file) => fs.existsSync(path.join(cwd, file)))
    if (lockfile) return { pm, lockfile }
  }
  const agent = process.env.npm_config_user_agent ?? ''
  for (const pm of ['pnpm', 'yarn', 'bun']) if (agent.startsWith(pm)) return { pm, lockfile: null }
  return { pm: 'npm', lockfile: null }
}

export const pmCommands = {
  npm: { run: 'npm run', exec: 'npx', add: ['install'], addDev: ['install', '-D'] },
  pnpm: { run: 'pnpm', exec: 'pnpm exec', add: ['add'], addDev: ['add', '-D'] },
  yarn: { run: 'yarn', exec: 'yarn', add: ['add'], addDev: ['add', '-D'] },
  bun: { run: 'bun run', exec: 'bunx', add: ['add'], addDev: ['add', '-d'] },
}
