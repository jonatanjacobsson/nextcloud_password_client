// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get saveLocalCopy => '在本地保存密码？';

  @override
  String get saveViewState => '保存视图状态？';

  @override
  String get ignore => '忽略';

  @override
  String get relogin => '重新登录';

  @override
  String get saveConfig => '保存配置？';

  @override
  String get userName => '用户名';

  @override
  String get enterCredentials => '请输入您的凭据';

  @override
  String get password => '密码';

  @override
  String get serverReached => '可以访问服务器。';

  @override
  String get serverNotReached => '无法访问服务器。';

  @override
  String get checkURLReachability => '检查服务器是否可以访问。';

  @override
  String get enterURL => '请输入服务器地址！';

  @override
  String get saveCredentials => '在本地保存凭据？';

  @override
  String get continueText => '继续';

  @override
  String get enterMasterPassword => '请输入您的主密码';

  @override
  String get saveMasterPassword => '保存主密码？';

  @override
  String get masterPasswordException => '主密码错误';

  @override
  String get clientPassword => '客户端密码';

  @override
  String get enterClientPassword => '请输入您的客户端密码';

  @override
  String get clientPasswordException => '客户端密码错误';

  @override
  String get ignoreMissingCredentials => '不再显示此消息？';

  @override
  String get nameColumn => '名称';

  @override
  String get usernameColumn => '用户';

  @override
  String get passwordColumn => '密码';

  @override
  String get urlColumn => 'URL';

  @override
  String get detailsColumn => '详情';

  @override
  String get notesColumn => '备注';

  @override
  String get revisionColumn => '修改';

  @override
  String get sharedColumn => '共享';

  @override
  String get statusColumn => '状态';

  @override
  String get systemMenu => '系统';

  @override
  String get systemMenuTooltip => '系统相关主题菜单';

  @override
  String get settingsMenuItem => '设置';

  @override
  String get helpMenu => '帮助';

  @override
  String get helpMenuTooltip => '获取帮助和更多信息';

  @override
  String get onlineHelpMenuItem => '在线帮助';

  @override
  String get donationMenuItem => '捐赠';

  @override
  String get reportIssueMenuItem => '报告问题';

  @override
  String get aboutMenuItem => '关于';

  @override
  String get accept => '接受';

  @override
  String get logout => '登出';

  @override
  String get syncRate => '同步间隔';

  @override
  String get save => '保存';

  @override
  String get about => '关于';

  @override
  String get recent => '最近用过';

  @override
  String get all => '全部';

  @override
  String get favorites => '收藏';

  @override
  String get shared => '共享';

  @override
  String get tags => '标签';

  @override
  String get security => '安全';

  @override
  String get secure => '安全';

  @override
  String get weak => '较弱';

  @override
  String get breached => '泄露';

  @override
  String get sharedWithYou => '与您共享';

  @override
  String get sharedByYou => '由您共享';

  @override
  String get passwords => '密码';

  @override
  String get folder => '文件夹';

  @override
  String get subfolder => '子文件夹';

  @override
  String get dark => '深色';

  @override
  String get light => '浅色';

  @override
  String get custom => '自定义';

  @override
  String get addTag => '添加标签';

  @override
  String get expired => '不安全（已过期）';

  @override
  String get duplicate => '不安全（重复）';

  @override
  String get sse1r1 => 'SSEv1r1 简单加密（第 1 代）';

  @override
  String get ssev1r2 => 'SSEv1r2 简单加密（第 2 代）';

  @override
  String get ssev2 => 'SSEv2 高级加密（SSE V2）';

  @override
  String get noEncryption => '没有加密';

  @override
  String get serverEncryption => '服务器加密';

  @override
  String get clientEncryption => '客户端加密';

  @override
  String get id => 'ID';

  @override
  String get lastEdited => '最后编辑';

  @override
  String get created => '已创建';

  @override
  String get statistics => '统计数据';

  @override
  String get themes => '主题';

  @override
  String get login => '登录';

  @override
  String get general => '常规';

  @override
  String get share => '共享（仅在线）';

  @override
  String get localChangesOverwriteHint => '更改保存在本地，可能会在某个时候再次从服务器覆盖！';

  @override
  String get passwordRemoteUpdateError => '无法远程更新密码。';

  @override
  String get folderRemoteUpdateError => '无法远程更新文件夹。';

  @override
  String get passwordMenu => '密码选项';

  @override
  String get folderMenu => '文件夹选项';

  @override
  String get tagMenu => '标签选项';

  @override
  String get createPassword => '创建密码';

  @override
  String get editPassword => '编辑密码';

  @override
  String get deletePassword => '删除密码';

  @override
  String get createFolder => '创建文件夹';

  @override
  String get editFolder => '编辑文件夹';

  @override
  String get deleteFolder => '删除文件夹';

  @override
  String get tag => '标签';

  @override
  String get deleteTag => '删除标签';

  @override
  String get editTag => '编辑标签';

  @override
  String get createTag => '创建标签';

  @override
  String get initError => '初始化应用时出错！';

  @override
  String get installationInstructionGeneral => '请按照安装说明操作！';

  @override
  String get installationInstructionWindows =>
      '在 C:\\Windows\\System32 安装 libsodium';

  @override
  String get installationInstructionLinux =>
      '请安装 libsodium、libsecret、libjsoncpp 和 asecret-service！';

  @override
  String get installationInstructionMacOS => '请安装 libsodium！';

  @override
  String get confirmRevisionTitle => '还原版本？';

  @override
  String get confirmRevisionText => '是否要还原此版本？';

  @override
  String get restore => '还原';

  @override
  String get cancel => '取消';

  @override
  String get create => '创建';

  @override
  String get folderName => '文件夹名称';

  @override
  String get languageSelection => '选择语言';

  @override
  String get searchPassword => '搜索密码';

  @override
  String get searchUser => '搜索用户';

  @override
  String get passwordSharedWithYou => '与您共享此密码';

  @override
  String get parentFolder => '上级文件夹';

  @override
  String get folderNotEditable => '无法编辑根文件夹。';

  @override
  String get folderNotDeletable => '无法删除根文件夹。';

  @override
  String get notYetImplemented => '尚未实现。';

  @override
  String get folderRemoteDeletionError => '无法远程删除此文件夹。 ';

  @override
  String get rootFolderDeletionError => '无法删除根文件夹。';

  @override
  String get passwordShareAllowEditing => '允许接收用户编辑密码（当前拒绝）。';

  @override
  String get passwordShareDenyEditing => '拒绝接收用户编辑密码（当前允许）。';

  @override
  String get passwordShareAllowSharing => '允许接收用户共享密码（当前拒绝）。';

  @override
  String get passwordShareDenySharing => '拒绝接收用户共享密码（当前允许）。';

  @override
  String get deletePasswordShare => '删除共享';

  @override
  String get passwordShareExpiration => '设置到期日期';

  @override
  String get loginFlowTimeout => '登录时间过长，已过期';

  @override
  String get sharePasswordWithUserTitle => '与用户共享密码';

  @override
  String get sharePasswordWithUserDescription => '确定要与所选用户共享此密码吗？';

  @override
  String get deleteShareWithUserTitle => '删除与用户的共享';

  @override
  String get deleteShareWithUserDescription => '确定要删除与所选用户的共享吗？';

  @override
  String get searchUserInShareNotUnique => '没有（唯一）用户。';

  @override
  String get passwordGenerator => 'Password generator';

  @override
  String get generatePassword => 'generate password';

  @override
  String get regeneratePassword => 'generate new password';

  @override
  String get passwordLength => 'length';

  @override
  String get includeLowerCaseLetters => 'lowercase letters (a-z)';

  @override
  String get includeUpperCaseLetters => 'uppercase letters (A-Z)';

  @override
  String get includeNumbers => 'numbers (0-9)';

  @override
  String get includeSpecialCharacters => 'special characters (!?&%...)';

  @override
  String get avoidAmbiguousCharacters =>
      'avoid ambiguous characters (l, 1, O, 0)';

  @override
  String get usePassword => 'use password';

  @override
  String get customThemeColor => 'theme color';

  @override
  String get customThemeDarkMode => 'use dark colors';

  @override
  String get fetchingPasswords => 'fetching passwords...';

  @override
  String get copiedToClipboard => 'Copied!';
}
