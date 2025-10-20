# 🔧 Guía: Subir tu Aplicación UI5 a GitHub

## 📋 **Prerequisito: Instalar Git**

Git no está instalado en tu sistema. Necesitas instalarlo primero.

### **Paso 1: Descargar Git**
Descarga Git desde: https://git-scm.com/download/win

**Configuración recomendada durante la instalación:**
- ✅ "Git from the command line and also from 3rd-party software"
- ✅ "Use Windows' default console window"
- ✅ "Enable Git Credential Manager"

### **Paso 2: Verificar Instalación**
Después de instalar, abre una nueva ventana de CMD y ejecuta:
```cmd
git --version
```

Deberías ver algo como: `git version 2.43.0.windows.1`

### **Paso 3: Configurar Git (PRIMERA VEZ)**
```cmd
git config --global user.name "Tu Nombre"
git config --global user.email "tu-email@ejemplo.com"
```

---

## 🚀 **Después de Instalar Git**

### **Opción A: Ejecutar Script Automático** (RECOMENDADO)

He creado un script que hace todo automáticamente:

```cmd
D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp\git-setup.bat
```

Este script:
1. ✅ Inicializa el repositorio Git
2. ✅ Agrega todos los archivos
3. ✅ Crea el primer commit
4. ✅ Te muestra los pasos para subir a GitHub

---

### **Opción B: Manual (Paso a Paso)**

#### **1. Inicializar Git en el Proyecto**
```cmd
cd D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp
git init
```

#### **2. Agregar Archivos**
```cmd
git add .
```

#### **3. Primer Commit**
```cmd
git commit -m "feat: initial commit - UI5 TypeScript app"
```

#### **4. Crear Repositorio en GitHub**
1. Ve a: https://github.com/new
2. Nombre del repositorio: `ui5-demo-myapp`
3. Descripción: "My first SAPUI5 TypeScript application"
4. ✅ Public (o Private si prefieres)
5. ❌ NO inicialices con README (ya tienes archivos)
6. Click en "Create repository"

#### **5. Conectar con GitHub**
Reemplaza `TU-USUARIO` con tu usuario de GitHub:
```cmd
git remote add origin https://github.com/TU-USUARIO/ui5-demo-myapp.git
git branch -M main
git push -u origin main
```

#### **6. Ingresar Credenciales**
GitHub te pedirá autenticación:
- **Usuario:** Tu username de GitHub
- **Contraseña:** Usa un **Personal Access Token** (no tu contraseña)

---

## 🔑 **Crear Personal Access Token de GitHub**

GitHub ya no permite usar contraseñas directamente. Necesitas un token:

### **Paso 1: Ir a Settings**
1. Ve a: https://github.com/settings/tokens
2. Click en "Generate new token" → "Generate new token (classic)"

### **Paso 2: Configurar Token**
- **Note:** "UI5 Development"
- **Expiration:** 90 días (o lo que prefieras)
- **Scopes:** 
  - ✅ `repo` (acceso completo a repositorios)
  - ✅ `workflow` (si usarás GitHub Actions)

### **Paso 3: Generar y Copiar**
1. Click en "Generate token"
2. **¡COPIA EL TOKEN INMEDIATAMENTE!** (no podrás verlo de nuevo)
3. Guárdalo en un lugar seguro (como un gestor de contraseñas)

### **Paso 4: Usar el Token**
Cuando Git te pida contraseña, pega el token en lugar de tu contraseña.

---

## 📝 **Comandos Git Útiles**

### Ver Estado
```cmd
git status
```

### Ver Historial
```cmd
git log --oneline
```

### Agregar Cambios
```cmd
git add .
git commit -m "feat: descripción del cambio"
```

### Subir Cambios
```cmd
git push
```

### Ver Remotes
```cmd
git remote -v
```

### Cambiar Remote URL
```cmd
git remote set-url origin https://github.com/TU-USUARIO/nuevo-repo.git
```

---

## 🎯 **Workflow Típico de Desarrollo**

### 1. Hacer Cambios en el Código
Edita archivos en VS Code o tu editor preferido.

### 2. Verificar Cambios
```cmd
git status
```

### 3. Agregar y Commit
```cmd
git add .
git commit -m "feat: descripción clara del cambio"
```

### 4. Subir a GitHub
```cmd
git push
```

---

## 📚 **Convenciones de Commits**

Usa prefijos para describir el tipo de cambio:

- `feat:` - Nueva funcionalidad
- `fix:` - Corrección de bug
- `docs:` - Cambios en documentación
- `style:` - Formato, espacios, etc.
- `refactor:` - Refactorización de código
- `test:` - Agregar o modificar tests
- `chore:` - Tareas de mantenimiento

**Ejemplos:**
```
feat: add product list view
fix: correct button alignment in Main view
docs: update README with installation steps
refactor: extract formatter logic to separate file
```

---

## ⚠️ **Troubleshooting**

### Error: "fatal: not a git repository"
**Solución:** No estás en un directorio con Git inicializado
```cmd
cd D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp
git init
```

### Error: "Support for password authentication was removed"
**Solución:** Necesitas usar un Personal Access Token, no tu contraseña.
Sigue los pasos de "Crear Personal Access Token" arriba.

### Error: "remote origin already exists"
**Solución:** Ya existe un remote configurado
```cmd
git remote remove origin
git remote add origin https://github.com/TU-USUARIO/repo.git
```

### Olvidé mi Token
**Solución:** Crea uno nuevo en https://github.com/settings/tokens

---

## 🔐 **Guardar Credenciales (Opcional)**

Para no tener que ingresar el token cada vez:

### Windows
```cmd
git config --global credential.helper wincred
```

La próxima vez que ingreses el token, Windows lo guardará.

---

## 📂 **Archivos que NO se suben a GitHub**

El archivo `.gitignore` ya está configurado para excluir:
- `node_modules/` - Dependencias (pesadas, se reinstalan con npm install)
- `dist/` - Archivos compilados
- `.env` - Variables de entorno secretas
- Archivos de IDE personales

---

## ✅ **Checklist Completo**

- [ ] Git instalado en el sistema
- [ ] Git configurado (nombre y email)
- [ ] Repositorio inicializado localmente
- [ ] Primer commit realizado
- [ ] Repositorio creado en GitHub
- [ ] Personal Access Token generado
- [ ] Remote origin configurado
- [ ] Código subido exitosamente
- [ ] Verificar en GitHub que todo está ahí

---

## 🎉 **¡Listo!**

Una vez completados todos los pasos, tu aplicación UI5 estará en GitHub y podrás:
- ✅ Compartir el código con otros
- ✅ Trabajar en equipo
- ✅ Mantener historial de cambios
- ✅ Hacer deploy desde GitHub
- ✅ Usar GitHub Actions para CI/CD

---

## 💡 **Próximos Pasos Opcionales**

### 1. Agregar README Personalizado
Edita `README.md` con información de tu proyecto.

### 2. Configurar GitHub Pages
Puedes publicar la app estática en GitHub Pages.

### 3. Agregar CI/CD
Configura GitHub Actions para build y deploy automático.

### 4. Proteger la Rama Main
En GitHub: Settings → Branches → Add rule

---

¿Necesitas ayuda con algún paso específico?
