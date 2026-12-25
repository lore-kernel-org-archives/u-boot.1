Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B804606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 14:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XHGXKtg3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4LPWJ2X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2809F6084E;
	Fri, 25 Dec 2026 14:30:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cqdX-fUVj_uU; Fri, 25 Dec 2026 14:30:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 225846081B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209051;
	b=UnGPai27aX7vu1x9yipt36bxXNUZXH2JG8zJMcyVnBPAxE7loHUbhC3TUUhMsVCDvrIx
	 HtCvR+hBXenvdzW48pN3IFzDo28TlHIv0OB5yxIiNFz7A+v1Xsb1IzaPHsrRVS7+2ud+e
	 tOBHEaJGh+TT2lbMlcbQ2B0uaVY1ibBpg5SaIjSSl/EVFa+fRAdImjX1dY3HGkCG7YX78
	 QU8LTWAQDznNja87110bJmuqI8gEyBHy6mgfieEs16NQBrFTFU09AyEjqc7CcnPCJFuAK
	 OIzRvxRRrEJ/ANFXklNpRlyecDdwezrfr+eRHbs7I7ASlwu3zdXkVv9Y/g7F140jFcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209051;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=rZLBcwtjEeuNYIaMnUyNUOhWYp1XsOeZn4JSg8TuWS8=;
	b=KOTqrME0e7GEcl0Pyx07vPsN4ZyRDzPsmVdNOzup3no42ga1qehdk+z145FWUV1FfwoA
	 6FGA7+jp9VGOvlwo5QEnuwwC+Sa/nfll6HI3KzyH/y5hJ8auJ99CkkzAN39FdS70i0CRy
	 UTFolCMgSrz+SAPVgXXo30vul72pXh+AGouhccdYR8XeaWCH8bq26chTIH/f5vsYDruME
	 ca4L+d2c63BlXo7elEhHsRCTjLYeqA7LQ7+MhdhWzo1D3jBpQ5Ehzod+nn59ZkCHU6cDh
	 0570s4i2rlBTc8X5KOxkP9Mv7zOXHWFR7c8+thehghOxfJAUSiAqnBzqe096bdc+Nlw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798209051;
	bh=rZLBcwtjEeuNYIaMnUyNUOhWYp1XsOeZn4JSg8TuWS8=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=XHGXKtg3PhVIBmGMa6HvOe5DWZUdmk/2trbVnwPwrCHDt/Bz2Ebz/MiW3YB9QY5nH
	 JhPLG59UEMLU5rHYcvmXyKIGjXk/MykaZLsb4cnvHYXqCpeE0Qrjyc2zgUlMUr51hI
	 hHNStjhLJfFu+tCN2C67ZYwJETkulyOHK8wDy16gUYL/f0kbP/+nhrsr6CMNU6YnoN
	 2xJ0me99SZwBgcSREdyiBAutc7Epw+epihoX1ZbBYdqygT1IxOI2SQxtmJhKe/wM/r
	 8QEOMk2hqGJ0dV62jQd9B+GGNb13ICD8r0+rh6AFErUp9w2a7ZvwNFphecxsx9jU+8
	 HGI+hdimUyYKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 225846081B;
	Fri, 25 Dec 2026 14:30:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3002D330
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 10:07:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1EC4380CDA
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 10:07:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MTuDdyYEzMaV for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 10:07:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3781B8096A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=a4LPWJ2X
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3781B8096A
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 10:07:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 09D5442389;
 Fri, 25 Dec 2026 10:07:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1A3D31F000D9;
 Fri, 25 Dec 2026 10:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798193257;
 bh=rZLBcwtjEeuNYIaMnUyNUOhWYp1XsOeZn4JSg8TuWS8=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=a4LPWJ2XiG9g0nLRg9/9V7faCyFejs2Q2T3H6dS0zvoJDwQWUpUQyPzsZvU/D9oLL
 YQDZkCBUwK7ztTcD5leP0vHsi11bFOUenpLi6Ya9SgkuXbunhJG5mj+5mI7IaSC7An
 mykPTuWmAugPmR+jJju+Fg0xbhheV3mAn7A5xt5gGG4gMeY4kTGJIcmDVTiLSOWkd5
 ys+tGcYyRSA5a6Z2I00M16aeKwfsXFuVNf/jxTThA+JBO2In+cjSKf6miKn2/hl5C9
 NTYosxk8Eab3D2bhmdDA0GyD3Mn5sE2KeydZUSa06u2c9uUPzWeGlVkCCSuwHB2V4A
 O1fSy9VA3e7Pw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6A36A5790B;
 Fri, 25 Dec 2026 10:07:36 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Fri, 25 Dec 2026 11:07:16 +0100
Subject: [PATCH] efi_loader: find the vidconsole anywhere in stdout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-efi-console-vidconsole-v1-1-415d93f29475@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWMQQqDQAxFryJZO6ABDe1VShc6E9tImSkTFUG8u
 7HS3X/w/ttAOQsr3IsNMi+ikqJBXRbg3118sZNgDFhhWyM2jgdxPkVNH3aLhP8MRHQzg6hBsPM
 3m7j+wo/nxTr3I/vprMG+H/cTTvh6AAAA
X-Change-ID: 20261225-efi-console-vidconsole-d77796127752
To: u-boot@lists.u-boot-project.org, u-boot@lists.denx.de
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, 
 Gregor Herburger <gregor.herburger@linutronix.de>, 
 Michal Simek <michal.simek@amd.com>, David Heidelberg <david@ixit.cz>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798193255; l=1704;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=lyoTihzh0En5h4hLnvsiJNEZHFq+E9190K+vCb9UtlM=;
 b=2EQ69qU0f/2xdnuLVThrIVvoGO8lWrC7EgLMXcNuOZPPwCEduP1j+Ngn+s1UFG8syjzcg+sqL
 AI7EsewExPPCx6+RphGPGwd89zYZVnNi7IIphe4y+LHJusFOq/qVMY3
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 14:30:44 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Match "vidconsole" anywhere in the list so the mode follows the screen
as it already does with stdout=vidconsole alone.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
On phones stdout is usually serial,vidconsole but the serial port is
rarely connected and the screen is the console that gets used.

The EFI console size query only recognised stdout starting with "vidconsole" so
it fell back to serial and left the text mode at 80x25 on a large display.

For example BengalOS (https://bengalos.phosh.mobi/) boots systemd-boot through
EFI and its boot entries are shown misaligned.

A similar change was posted before together with taking the smaller of
the two sizes but did not get merged:
https://patchwork.ozlabs.org/project/uboot/patch/20210804102217.2419510-2-art@khadas.com/
---
 lib/efi_loader/efi_console.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/efi_loader/efi_console.c b/lib/efi_loader/efi_console.c
index 8d076058280..b4bfe737e54 100644
--- a/lib/efi_loader/efi_console.c
+++ b/lib/efi_loader/efi_console.c
@@ -344,7 +344,8 @@ static int __maybe_unused query_vidconsole(int *rows, int *cols)
 	struct udevice *dev;
 	struct vidconsole_priv *priv;
 
-	if (!stdout_name || strncmp(stdout_name, "vidconsole", 10))
+	/* stdout may list several devices ("serial,vidconsole,usbacm") */
+	if (!stdout_name || !strstr(stdout_name, "vidconsole"))
 		return -ENODEV;
 	stdout_dev = stdio_get_by_name("vidconsole");
 	if (!stdout_dev)

---
base-commit: ece349ade2973e220f524ce59e59711cc919263f
change-id: 20261225-efi-console-vidconsole-d77796127752

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>


