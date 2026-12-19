Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDF3606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 04:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wQwCZaxf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC/Bw9NB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B3E1606BB;
	Sat, 19 Dec 2026 04:55:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IyIy595bvwp4; Sat, 19 Dec 2026 04:55:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 73668606C1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797656143;
	b=q63O2PK9N6QvsRxGeALIuZrVjgSwLzHe8YW2oPT7YvezSb/cdAqaLjyQltJIhwYvnrjs
	 hZaysXcKxfKy3NegRtHYiXIdgA6ud2/xTOzTPkLBhK3rmMTKz6nzerVG/lWNxp090F3D4
	 5d2VuioY8JX4hxP9nTDquFHX1gRuVjk+NTsMOLagN0/U2pZRo7bySlcAvSZY5X4QbTmxn
	 TFsrG0SMYVS8J8dTDY/7e7I0NOHjjBQks4jdp5g5Ty1nKFLU2dbWR2lH+93OsKrPcFucj
	 /q4U5MY5qtbKgYcnqEIkkJB/EMCFdq7YMhYGfFk6pKd1+UoTfm9DYJ29UGcms1pXDXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797656143;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ux79xxWVtvaejKF+Rak4lqMNQ2Vdk5RsHGx/KKXtF+0=;
	b=WglSeFTzWSvDgNnRwyLHTqasD433IhHKjEvtXLb8l/ljNMVuY1X6k1hrpmnt8mH/CCzV
	 khXwgm3nDlEIepDN8fx+4rRGfdnCxOpvsvSZbZaeoBH9+9HfxD4Ixt2XU4r/PB1gzUTX9
	 0Yb3EnHOqRdX7rIENZBY8ZNB9qGK2MkTeltNCPc3UoQi2qSMgczXqy+2s+di2UWdgTBIf
	 jz7B7J6M5VK9HDOTOihVHH0JA1CKXF8UGxoBCLbMGSfKmq1Ty7XNyj/FxHYXZVMDfXIB7
	 +7Aj22gvIQdC75loScgBDw9Rojjvkt+PEtc8YQ/6VQpBJYgs7MvPlo63BEJOQasvDtw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IC/Bw9NB";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797656143;
	bh=ux79xxWVtvaejKF+Rak4lqMNQ2Vdk5RsHGx/KKXtF+0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wQwCZaxfcOTXx68tt7lmKi1cIWf2ts5qAH334RXrv1ZhS4RZ4uQdVh2jHB4YrmLYu
	 n4O8rCASNe2LUluJumWnm+lnS9f3+6THY0dX1m34PANE4VMQQqCSZK8oPxEeECnfN1
	 47RG7h6HLGlFaYPR1BNqKYpkdbQjTq1gheB799h/A42SBnBsHGj8A73LdA244XrNKQ
	 ddwdBUai6tLV3m2UFyWfrQiCNyAS4ykmwlMw6XmrvDVvK4szmyS68LbZHdnYf6CcUs
	 0iFZNcAlqD7BnlJEctnd9i/8HmmUVjmwVXuIrQhoBAlTQn7Ds4QU8siR7MqNBiSPUl
	 ZD8KEioBW3igA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 73668606C1;
	Sat, 19 Dec 2026 04:55:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E07C30A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:55:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F3F66606C1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:55:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mgaLFXhIkkPH for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 04:55:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 56C4B606BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=linusw@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=IC/Bw9NB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 56C4B606BB
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:55:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ABE756144D;
 Sat, 19 Dec 2026 04:55:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35BE51F000D9;
 Sat, 19 Dec 2026 04:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797656139;
 bh=ux79xxWVtvaejKF+Rak4lqMNQ2Vdk5RsHGx/KKXtF+0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=IC/Bw9NB/hOL5HHPX5HvpsNJOznN65HqXGS/TgLink2EisKemRrgw0FgsXXYM1S/V
 9iyUhMqQWI0nR6kn14E1BBXhWjrHYPtJKHgfTiQEOSWOQGnmSs3XjALTSvXMGeU4q4
 tNLDUkBrkqp6TE/FBA2LAv7kB8v0uE3RX95JRAIN6KHrgoWxLYs3nD3amx/zYO/OUE
 NbmojqsBo3Xz527Wl/WQvbhc+RP/h3Cwwl1adQK/dcYh53Cbg9KpIyUv0V9PnbwfOM
 rHJV2Fow/cRpY/IkSHtZyVn4Qt1hUFn1v1g9hXA9JE4Mjil8OTdgRab/NcVNpbh6Op
 q7R36pZgXQisQ==
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 19 Dec 2026 05:55:32 +0100
Subject: [PATCH v2 1/2] configs: stemmy: Disable the ARM32 GRUB workaround
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-stemmy-no-grub-workaround-v2-1-85c9f55f953d@kernel.org>
References: <20261219-stemmy-no-grub-workaround-v2-0-85c9f55f953d@kernel.org>
In-Reply-To: <20261219-stemmy-no-grub-workaround-v2-0-85c9f55f953d@kernel.org>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Hansson <newbyte@postmarketos.org>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Stemmy boots via systemd-boot and does not need compatibility with
GRUB versions older than 2.04. Disable the workaround so that EFI
ExitBootServices() leaves the caches enabled instead of calling
cleanup_before_linux().

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 configs/stemmy_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/stemmy_defconfig b/configs/stemmy_defconfig
index 982eeab391c0..b34a8c8c7190 100644
--- a/configs/stemmy_defconfig
+++ b/configs/stemmy_defconfig
@@ -14,6 +14,7 @@ CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x100000
 CONFIG_DEFAULT_DEVICE_TREE="st/ste-ux500-samsung-janice"
 CONFIG_SYS_BOOTM_LEN=0x4000000
 CONFIG_SYS_LOAD_ADDR=0x100000
+# CONFIG_EFI_GRUB_ARM32_WORKAROUND is not set
 CONFIG_BOOTSTD_FULL=y
 CONFIG_OF_BOARD_SETUP=y
 CONFIG_BOOTCOMMAND="bootflow scan -lbG"

-- 
2.56.1

