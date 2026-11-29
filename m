Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A077B606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ndARRxGM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwPzQ0Ck
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 808E780C41;
	Mon, 30 Nov 2026 07:17:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1h1Rbtt-E-zO; Mon, 30 Nov 2026 07:17:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 46B6580C38
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023071;
	b=IocFKwCFwasGtZ/unrIE/7D6nOLgz4g6wOn2nfaUONv1Iw1LMD/azA8B3D2eE8XJzJr7
	 cm4QHe9hSg+ZgcnJnlfIY+hE+dI350QKKUdtUGs5E7cV/VrjLINL604FC3CFe8COzaATG
	 mOj0roAg2ONgQWQl8A/lFtI0F7DkU0vMFVOanqDMcTpAISfhYYsVDSfpx6uJEKr1HIMKn
	 GPYHjbusVlg5NZpQ+QWOR5r0FJDGmqIGmM6EVhTCIyorLITFP7vsEhb0XOKViOh71QT1u
	 ihI4xMDYtt7gWNKs5Iocj2OSDFOLlZcYKwxfK+xQeZYKHw5n8geZhZe2HD/gUqHGWAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023071;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=R16x+O6g5j5stsGBgwyDnpyPzY3VNCels+U7F0WWkWo=;
	b=MrhzM/O7SGMKJMxAgVPuOkwjqUxHsrfEwZTrx03KwA1TmDCRwtaCnILsh2njfC0m0q3k
	 6L9d6BVq5u4psCRZyqW7koWjzMA1NtpFsTFznge26iH6t2MRQaAACENrVVStV/HBrMWog
	 TGNQ0yZfmcNtMY7UrIi0pkPHsGm1esXE+v9K+sJB36UfIKQPpEGFvxLHpYZ/C+UepBDBu
	 Kv2Orxf7Q5gkMmuNdzPXMUIj1GXy4llNIMJTZ15lkqTx9KPOwwYwHIyQSZGZu50AleI14
	 rIouIdp5f1KDeKRIc1mbTbTlsRrZrtPnasR3B+lcFndOG3nwtkKmVUehmQCTbQ0CEIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023071;
	bh=R16x+O6g5j5stsGBgwyDnpyPzY3VNCels+U7F0WWkWo=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=ndARRxGMuoSA90Aqdkqbp15aDSbfeJrfuRs0bMVSNXWyvwE4wXudDS54Td4r1f2tr
	 ag6350HY58F7PMCAXfJdyzk77T9l+kmRC7Bg0EQgmXQviGr0db9oHf+3ni6BInAYH/
	 cKZ4voigH7TA4S+80jEVQj1zMDCGUql/DYu4ZNRraq3eNvxtACv0AFFx8a1VQeRGgT
	 UBbODPqeUxyUhFBf2m59sSmcKAK+cCKy+q+sGH/602Z+MtVpw9ClnwHa2+6oN01gjl
	 71Je/YHQWe4ymbpSmKalwK7zAhIc2CLw76+WfNmtW0v4wb9Ge1DNOGVAVkk0IAC4bm
	 1CsRFWvHyqU0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46B6580C38;
	Mon, 30 Nov 2026 07:17:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 216553D9
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:08:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0798840514
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:08:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m7S6IMwlg-4y for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 17:08:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE6D040503
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+jerome.berclaz.proton.me@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EwPzQ0Ck
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EE6D040503
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:08:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D8CE560230;
 Sun, 29 Nov 2026 17:08:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F2BF81F000C1;
 Sun, 29 Nov 2026 17:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795972107;
 bh=R16x+O6g5j5stsGBgwyDnpyPzY3VNCels+U7F0WWkWo=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=EwPzQ0CkokwFjd3WagxbQyniy6uvyZppQeIMvN2fTcrL+s4zoYuL2if9WQdeRGFf8
 CLj0KDfDSEUSegyYsQkCWWr2/yNfENwRajRbZUxsrbEJdRuByIIwqN3YXnxSelOHx+
 i3p/lDd4VwsPlFyrrqRBvtc7P4RxVf5DI1kOD7xiKnD58B5LPYFGSw2PToYQrVsaTr
 mR8CXPILWcpAb3xk7Js+Jx3/PHob5HT4jjok1S6iIDP7Xe9ZRdK+nlFyvCTxqXr+ML
 bXlH6zRig65eZkswd6O4Uj/kXrBe1Qj+iBUpUHFwLkUL/1hdcka+lW8f17ufX4pzYB
 F9k5PVR+b5KQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 58DA54E527;
 Sun, 29 Nov 2026 17:08:24 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sun, 29 Nov 2026 09:08:22 -0800
Subject: [PATCH] ARM: tegra: warmboot: encrypt the header fields and the
 copied code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-tegra-warmboot-encrypt-v1-1-972cd7fcf791@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDtgIhTTq5QuknTUEUxkEn+Ke
 Pemdfkt3jsgkTAleFQHCK2cOIYCdavADzb0hPwuBl3ru1LaYKZeLG5WJhdjRgpePnNG7xrTttr
 VqjNQ4lmo4/0/fr4up8WN5PPvBuf5Bf+jtst6AAAA
X-Change-ID: 20261129-tegra-warmboot-encrypt-cb39882b01f9
To: Ion Agorria <ion@agorria.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3502;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=cENW+omC2Uij1/6mJLjb8Opa4nBulvYreCZazbp3eIQ=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNk8Mezp27/x96T+DedTLAl26Yuw3tL/6GdYecskvqALv
 sZVbQIdpSwMYlwMsmKKLKwNhqnzT7AFFOrPOwQzh5UJZAgDF6cATMR/MsM/O1ctt9w1X/MXthhp
 nmCNLl7HaXKMq+UJK2+sqryWPcNxRoYmnaK87WGHphX8uWOxs3biD68k+7CfxT9Yo+d9idWuSmA
 GAA==
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:34 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: jerome.berclaz@proton.me
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jerome Berclaz <jerome.berclaz@proton.me>

On ODM production secure devices, the encrypted warm boot image built
by warmboot_prepare_code() is corrupt, and the boot ROM rejects it.

encrypt_wb_code() expects its source to have the same layout as the
image, a header followed by the code, and skips the first 0x20 bytes
(up to random_aes_block) of both. But it is called with wb_start, the
bare code without a header, as the source. As a result, the header
fields after random_aes_block (length_secure, destination, entry_point,
code_length) hold code bytes 0x20-0x3f instead, the first 0x40 bytes of
the code are missing from the image, and 0x40 bytes past the end of the
code are read. The boot ROM decrypts the image, finds invalid header
fields and rejects it.

Fix this the way the unencrypted case already works: copy the code
behind the header first, then encrypt the header and the code in place.
Also stop on an encryption error instead of signing a partly written
image.

Tested on a Tegra30 device (Microsoft Surface RT, ODM production secure)
with a port of this code, by decrypting the generated image with the
device's SBK. Before this change, the destination and entry_point fields
held code bytes. After it, the header is as expected (destination =
entry_point = NV_WB_RUN_ADDRESS, correct lengths), the CMAC is valid and
the code is intact. LP0 resume itself could not be tested on that
device, which fails later for unrelated reasons. Build-tested for
seaboard.

Fixes: f230bc6cf7b1 ("ARM: tegra: Add LP0 support for ODM production")
Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
I found this while porting the Tegra20 warm boot code to Tegra30 for the
Microsoft Surface RT. The bug is in the shared Tegra20 code, so I'm sending
the fix on its own.

The problem was investigated, and this change and its description written,
with the help of an AI coding assistant; I reviewed the change and
checked it on my device as described above.
---
 arch/arm/mach-tegra/tegra20/warmboot.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/arch/arm/mach-tegra/tegra20/warmboot.c b/arch/arm/mach-tegra/tegra20/warmboot.c
index 3fd39fe3c..153d74e03 100644
--- a/arch/arm/mach-tegra/tegra20/warmboot.c
+++ b/arch/arm/mach-tegra/tegra20/warmboot.c
@@ -284,12 +284,20 @@ int warmboot_prepare_code(u32 seg_address, u32 seg_length)
 	dst_header->entry_point = NV_WB_RUN_ADDRESS;
 	dst_header->code_length = length;
 
-	if (is_encrypted)
-		encrypt_wb_code((u8 *)wb_start, (u8 *)dst_header,
-				length + sizeof(struct wb_header));
-	else
-		/* copy the wb code directly following dst_header */
-		memcpy((char *)(dst_header + 1), (char *)wb_start, length);
+	/* copy the wb code directly following dst_header */
+	memcpy((char *)(dst_header + 1), (char *)wb_start, length);
+
+	/*
+	 * Encrypt in place, from random_aes_block on: the header fields the
+	 * boot ROM checks after decryption (length_secure, destination,
+	 * entry_point, code_length) and the code that follows them.
+	 */
+	if (is_encrypted) {
+		err = encrypt_wb_code((u8 *)dst_header, (u8 *)dst_header,
+				      length + sizeof(struct wb_header));
+		if (err)
+			goto fail;
+	}
 
 	if (is_signed)
 		err = sign_wb_code(seg_address, dst_header->length_insecure);

---
base-commit: b5fc0252c90c6949f9b72a727bc87b066a183986
change-id: 20261129-tegra-warmboot-encrypt-cb39882b01f9

Best regards,
--  
Jerome Berclaz <jerome.berclaz@proton.me>


