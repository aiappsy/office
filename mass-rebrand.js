const fs = require('fs');
const path = require('path');
const { globSync } = require('glob');

const projectRoot = process.cwd();

// Files to process
const files = globSync('**/*.{md,json,js,jsx}', {
  ignore: ['node_modules/**', 'dist/**', 'build/**', '.git/**', 'package-lock.json'],
});

files.forEach((file) => {
  const filePath = path.join(projectRoot, file);
  if (fs.lstatSync(filePath).isDirectory()) return;
  
  let content = fs.readFileSync(filePath, 'utf8');
  let originalContent = content;

  // Replace URLs
  content = content.replace(/github\.com\/idurar\/office/g, 'github.com/aiappsy/office');
  content = content.replace(/idurar\.github\.io/g, 'aiappsy.github.io');
  content = content.replace(/www\.idurarapp\.com/g, 'office.aiappsy.com');
  
  // Replace Name
  content = content.replace(/Aiappsy Office/g, 'Aiappsy Office');
  content = content.replace(/Aiappsy Office/g, 'Aiappsy Office');
  content = content.replace(/office/g, 'office');

  if (content !== originalContent) {
    fs.writeFileSync(filePath, content, 'utf8');
    console.log(`Rebranded: ${file}`);
  }
});
