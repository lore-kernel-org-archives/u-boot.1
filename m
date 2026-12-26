Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38071606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 20:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WdiMUoF5;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev header.a=rsa-sha256 header.s=mail header.b=ftH30SM5;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mad1.rp.oracleemaildelivery.com header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256 header.s=prod-mad-20220811 header.b=kqRQ/4ji
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9CC680AA1;
	Sat, 26 Dec 2026 20:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NwdzIZEAPdtM; Sat, 26 Dec 2026 20:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4114B80A90
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315455;
	b=MohPfVdqoFkfWfLp+JD7CiYnKuAOqukmeVASj3OSwL52QFN6FqRx5DWJSKxpYkndeYdk
	 V7wfhJKUe8naea50ZUSGAFHeub8BrCFZeOpooubjwO4YUko5IbQgejiaQv780e5r4hJU+
	 j5RfIrQfvpIGX7pilwG6WaZJ2pF2PWLXSSTDOQembFrdwLtysUBafs0d1KqUv2beaA0+s
	 ymwN+5o7/e1Fd/4btl+8U6DEDwK4MKLCfAj4nqqpV5H8Oa3+802F+FvWkohWHlbvV8iYD
	 Is5J+MdE1gbICfYdlpmAlQI46nE61SgxaF13DCoiqvYfhxmhghDyqwqKeMmYtB+ziAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:Received:List-Unsubscribe-Post:From:To:
	 Cc:Subject:Date:Message-id:X-Mailer:MIME-version:Content-type:
	 Content-transfer-encoding:Reporting-Meta:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Y5H2/o5K+x+/Y3/RsVqlPsyhbsmhhuJwEuV8pGq2/QE=;
	b=EbsBcVRTmFVmDTcHCh4E3ERc259B7JUgdRzAm2kInUe9oSOoGTrshoIDr4uy9q898kMb
	 3PjkEhUlvEzUf7JD8qnYmOYVGM0LrQyt2AqZwjZ53OoXfAVopwkgAAgVLvefgOPVUufn6
	 Hnv8A6GDidx51ZBTq0O3PGO1wLd062W8KhFMobJT1ZLMbt9U31+WKLS389Dd72lLXaX1r
	 IYqCQQRh4zTJx6zQY69Bznsj+QiCjUkrQqIo30RchbY2ryzuAg0qTGy7sI8B1zLeGeZZo
	 tsXegcB/XgMItz/RnUIh8GwzWhg2as3cgWZqeXPIIxF35UD5hW4Jc7c69W8lH/80eSg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798315455;
	bh=Y5H2/o5K+x+/Y3/RsVqlPsyhbsmhhuJwEuV8pGq2/QE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WdiMUoF5zfDY7ERdAZmWKrfpzof4acwYnND2wERwbdX8eUSbonZpyMtcS8H1Gswir
	 7pQwNjMS0yVDATTZ2ru21y06+mAEgevhxlGC3rZtbHnRGeYeFsTd2IvzGB//2XADXH
	 gv/z6f7gSEbnY47iWVQCaAFd+IW/BLpMU4Sea2lwI1md+qCZ1fJJ7KeAHFC7SDwgDO
	 myUbeiD7xT/qWX5N8zpBc4m7Qt8/peiBLC6X0JWlz22fFp/6QgxgQTS8a2KewjMNeq
	 pw6JT2KXNYxfIKUWb/PVkspYOIs/i68kunQZB2fJnpdOqp5TirhaaMyI82U000iJqx
	 ImFdm8sexdS6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4114B80A90;
	Sat, 26 Dec 2026 20:04:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 001D62A8
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 20:02:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E5EC060600
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 20:02:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id boqXxZJKFH5D for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 20:02:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 071D1605F5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=155.248.140.127
X-Greylist: delayed 303 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 26 Dec 2026 20:02:19 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=alegon.dev
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev
 header.a=rsa-sha256 header.s=mail header.b=ftH30SM5; 
 dkim=pass (2048-bit key,
 unprotected) header.d=mad1.rp.oracleemaildelivery.com
 header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256
 header.s=prod-mad-20220811 header.b=kqRQ/4ji
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=155.248.140.127;
 helo=aee248adj127.mad1.oracleemaildelivery.com;
 envelope-from=bounces+u-boot=lists.u-boot-project.org@mad1.rp.oracleemaildelivery.com;
 receiver=<UNKNOWN> 
Received: from aee248adj127.mad1.oracleemaildelivery.com
 (aee248adj127.mad1.oracleemaildelivery.com [155.248.140.127])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 071D1605F5
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 20:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=mail; d=alegon.dev;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=Y5H2/o5K+x+/Y3/RsVqlPsyhbsmhhuJwEuV8pGq2/QE=;
 b=ftH30SM5Gwm4HzL7adjFPjJuabYk95Pm7JDPid+SZdjozMtw9JLcfEFwjnWiqbm/woN9IaW2P1kg
 2kLVP5YgUZSLKWPY2nDHAgRLs+M3CF4BpU1nvf7kMl2U3us34Bnt7j07+WzRvoca5/cm1C6t4sul
 M5PuswZOLZLn1UsM0o8BNiaT4mpU3jm1gxbS12dnaiZ8wt107FlGQ8ntlg70J97p9YAqoB+fAvdl
 z+E9ytQIxeFPsMYG3np3jSf+/ZA0qIKSkJVBiomY2DQ8IBgakIOlxpOuBa5uXX1Q1O2buNeLULkv
 NK836HW7gTsFbEUplaK4i9E1W/VwSqw/0llM4w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=prod-mad-20220811;
 d=mad1.rp.oracleemaildelivery.com;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=Y5H2/o5K+x+/Y3/RsVqlPsyhbsmhhuJwEuV8pGq2/QE=;
 b=kqRQ/4jiI774uihBHu89xf1GCoEx1hDIKwjqXNZj29pracFVA0QAgxx3mJtOcKgIiL9Yc3tRaE+9
 VsOJrkC/wHir/jf+CteeB+2nb6Lc07ZW/w85hxkpZ/2jpy8BeRd3ZSNzbxvP/yapPjxx4nkiCqpj
 2xQI8n2ndhZ5TZxeDzHz2J1Ux0e+/qEM+B3kry6c6uATO1nsOf2/LffhtnLWTcYNPQXuN27z3vk4
 7lASokgjIZ4ffxc8SzDzXRgxU9+ev0BXXSjxkBZp889FiEx26parxWoNxN+VxsR8TVRh47N0n1Pt
 C/saaEIsmtO8I8AmiZSkY3l66//NgQJO8ot+Mw==
Received: by omta-ad1-fd1-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com
 (Oracle Communications Messaging Server 8.1.0.1.20261204 64bit (built Dec  4
 2026)) with ESMTPS id
 <0TQO0TSET4RD3620@omta-ad1-fd1-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com>
 for
 u-boot@lists.u-boot-project.org; Sat, 26 Dec 2026 19:57:13 +0000 (GMT)
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>, 
 =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
Subject: [PATCH] boot: bootmeth_efi: Support compiling without PXE (BOOTP/DHCP, 
 TFTP) support
Date: Sat, 26 Dec 2026 20:56:41 +0100
Message-id: <20261226195641.2514977-1-me@alegon.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-version: 1.0
Content-type: text/plain; charset=UTF-8
Content-transfer-encoding: 8bit
Reporting-Meta: AAE065kbhZpqa+jRfQPDEpOGTOpvDHaSdcNiZZpWNLdeRBVEfF/zEt7kaSgtP8nm
 /U6+hNK1faU4JwTg3Fx8yXjwQklqx4tajGZ8wifqr1UoaE8X2bhQo2UlmD6N8PXb
 s1UxkPnl9jJ/w1I7lF/taGknDKQ4xy/E0Tflt50ngzr+ZNI+ohQxz2CpwkQbqBpL
 Wu39yekmYMSIz6nit4rlnjhhdPZ9hhgjS0IzOnGpxWwf++26ZTwUd8qfgZulp0fG
 Sg5a7O4ssWy+tAm7LymVRSsP3OScWZTNDo7U765hdOyzb2FutCI6yaWEj8sBgjgU
 CAPc37T8EWgzZapZugbf3eI8TaZw4cJLu1xQJ+lwZ2+HYqzshjNwSJXEejVX49Fb
 fTIDLiKvKQ506/3k7wsUCJRoXmi2TqHfD5fs4Bup2OPtGyuFLm/7O9uXhFxxNg==
X-Mailman-Approved-At: Sat, 26 Dec 2026 20:04:13 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The `BOOTMETH_EFILOADER` Kconfig implies `CMD_TFTPBOOT` if `CMD_NET` is
set, but it does not force-enable TFTP support. Thus, it is possible to
attempt to build `bootmeth_efi` without `tftpb_run_argv` being defined,
which results in a compilation error.

Similarly, the network device path of the EFI bootmeth also calls
`dhcp_run`, which is defined if and only if `CMD_DHCP` is set, but the
EFI bootmeth does not require `CMD_DHCP` to be set.

However, the EFI bootmeth is useful for booting from local block devices
even when PXE support is unavailable. Conversely, a lack of PXE support
is desirable when using EFI HTTP boot or disabling network boot
capabilities altogether.

Therefore, let's fix the described compilation errors by always
returning an error from `distro_efi_read_bootflow_net` when the required
PXE support is not available, effectively disabling the network boot
path for the bootmeth.

Signed-off-by: Alejandro González <me@alegon.dev>
---
 boot/bootmeth_efi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/boot/bootmeth_efi.c b/boot/bootmeth_efi.c
index b315f41d870..d3eeaef24dc 100644
--- a/boot/bootmeth_efi.c
+++ b/boot/bootmeth_efi.c
@@ -27,6 +27,7 @@
 
 #define EFI_DIRNAME	"/EFI/BOOT/"
 
+#if defined(CONFIG_CMD_TFTPBOOT) && defined(CONFIG_CMD_DHCP)
 static int get_efi_pxe_vci(char *str, int max_len)
 {
 	int ret;
@@ -39,6 +40,7 @@ static int get_efi_pxe_vci(char *str, int max_len)
 
 	return 0;
 }
+#endif
 
 /**
  * bootmeth_uses_network() - check if the media device is Ethernet
@@ -219,6 +221,7 @@ static int distro_efi_try_bootflow_files(struct udevice *dev,
 
 static int distro_efi_read_bootflow_net(struct bootflow *bflow)
 {
+#if defined(CONFIG_CMD_TFTPBOOT) && defined(CONFIG_CMD_DHCP)
 	char file_addr[17], fname[256];
 	char *tftp_argv[] = {"tftp", file_addr, fname, NULL};
 	const char *addr_str, *fdt_addr_str, *bootfile_name;
@@ -299,6 +302,9 @@ static int distro_efi_read_bootflow_net(struct bootflow *bflow)
 	bflow->state = BOOTFLOWST_READY;
 
 	return 0;
+#else
+	return log_msg_ret("tftp", -EOPNOTSUPP);
+#endif
 }
 
 static int distro_efi_read_bootflow(struct udevice *dev, struct bootflow *bflow)
-- 
2.55.0

