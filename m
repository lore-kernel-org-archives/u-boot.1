Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDE7606A333
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RyFctgJH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPeOb6nG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0388F606A6;
	Sun, 20 Dec 2026 16:50:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AmvpyG4FscWf; Sun, 20 Dec 2026 16:50:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F646606FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785433;
	b=fdUucOrTbnik2NCvQOX4xOMVDkYpvhk8DF4eynl+JqUork8Xb5oVmziVgvc3EH/FeQc7
	 xSbTCX/UjFNab1NxWqbulfSMhbSebpWqRba77JZ0tgkJUTodqOt+2qeXUzUflMor7fmZg
	 Rpua+UuAr+FU878syimtGlAyF8YbV+WDnExCX1qGeHADD7xtUjanabfdCYEUtAC4sR//F
	 c6f6VNxbSG/674CfDTl0ZuNtlRR3lkRyOGFkNtrX6ABItvKGHz/gYYtxYjOQU5eBnRTJN
	 a/llFDsNSSUIS9yucxT70EFER6ypPx167DBRd1auAsNE/I98YjhnzdA4xWljndiM3Rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785433;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FFKhICokEotp3ZVp4G+RkiSUvqcFh4Iwd3pCYV8QpUU=;
	b=Rnu83mO+edwp+tmEZwCnTQFi3AMXqD3jCv8vWQOMLeVrENbkZQB7yzDw10cu2ggDpF+B
	 llM0168b2E1XKqNeZ3aEAOKVlxG807L/+DtiqIbqz7ecB8xjnJYV6AQHS2UgTIwROkgjd
	 8nY+FpxX/WPcXCS8dT/155IBbNPftj5CfuSn388lxsL3nyRgdOde9iQ6A5201jIoHuOHY
	 MsOoMl30F5DqBOKBnQnc/8IhEMLJsKBdikPSeFeIIqDzjavAHNW2vmNN1PZbOAC2AXntM
	 fpkm5QgwSrAbo+9Qtd/veT5zLgr6vV2ZKu635tkvpssIo4QHEQGgtKZsfH9FDHpjmsw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPeOb6nG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785433;
	bh=FFKhICokEotp3ZVp4G+RkiSUvqcFh4Iwd3pCYV8QpUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RyFctgJH1XNRrzwcezuaqLg2SLWu5gp+K3mr6bD/RP/F1xNfhX3+8BXOQIEtOPYby
	 Zbj+NhqipyqEMUT5u5LtXVazLDcHa7DGwuggoaGOJ/UScH05NJhrswWKno6+RjWhFR
	 Ic4ckEzLCCD+RrflxV6oDFwzvI5qO7+GgLfqVdVDjTQguOUJMM6F5ir47NfI7aQQOv
	 I0xFYc6mVukuw1G+OCtxB1cWqyLLZjQvlV5YQsL9Us5vjbPkgJ+KvhgAqEuy8xpTqR
	 HkJ5FaUjQgqI3cWu1qSpcVhNrD0c4T9NcYzMbCnsIL0y9BGed3JBKUTMTcYF2mSq+N
	 1AFMmofI3vTyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F646606FA;
	Sun, 20 Dec 2026 16:50:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EA1C2A8
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 55CD260603
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id soG6jXioWpHo for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 11:43:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 615F9605FD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22f; helo=mail-lj1-x22f.google.com;
 envelope-from=illania22@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=RPeOb6nG
Received: from mail-lj1-x22f.google.com (mail-lj1-x22f.google.com
 [IPv6:2a00:1450:4864:20::22f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 615F9605FD
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:18 +0000 (UTC)
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-3c052d47e9aso463581fa.0
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 03:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797766997; x=1798371797;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FFKhICokEotp3ZVp4G+RkiSUvqcFh4Iwd3pCYV8QpUU=;
 b=RPeOb6nGbd+9ENg9kpxNGtuFy+Pv33JmMe7IVjS5Eyv601oyMj6r2ifHmlcDmUbsi5
 MQ0N8BPwbKAXUETv4r+Tws1XQtv9HkOtzYAMUqRs6iDQrCG4k15tqMfiYOByD/AMZqh8
 O0gtFBblRQ0GUHz+doYO9HIo+6uD4HFrin6KsPzG5ZaRld0unbexmtqClv3uB7pnlK5w
 w1FM6vV4AYjxBHyyXLAqQGzluGtsQXYp2U/yNz5v5eLZxXV7JKh7BWdT10aG8TnLBT6f
 rVGkvCdQQSrvvJuYLf3dc55Lj2A/qMcUx6vGIH2WK/fcuFrBcUbn6zVxRNQLADzMYzcJ
 7C0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797766997; x=1798371797;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FFKhICokEotp3ZVp4G+RkiSUvqcFh4Iwd3pCYV8QpUU=;
 b=oCntyj7yPexM2Wxw/w4FpoyMNvS+wcwKsvmYn6kLbHdlm47/FJHLlbWSX54beDyENY
 MBI3/P1jrV1ESsIBjhHGcsj4m9MeQ+4Y0CEhyT7t4p0be2ElmXyTp6T57IObsUI3DKZE
 THGLGAb4AfKXusVW4x44QEwiovWfxa/dHXDinGh8anwmqtLNmHJG832w596MJv6ZRCii
 FA2tGDj0TzrNGanDBELqVAtvClzdUjKDPrO5QpJTdIXwQAWh6v0J4ym2yuzsP4ZBaAji
 87+WUDH+9r0wGkZOj2Mlj/2atuY94FY0OTmLXIB95tSK85sA3uMPnGluzbzCzmZ5ON0Z
 70mw==
X-Gm-Message-State: AB4q+uH6rQV3hnp/Zfc6JwbjwDIGBe7y+YP6g5HRH2JC5pSDZ3F5fKJz
 n9VvEPXwW+FTbrG8JPihlWdPKNJi0SqjYBsFes1Mn/Bhj9DlkOtTJvpcn7/gMPgkUxA=
X-Gm-Gg: AZFdTZdyHfj4aSFDIESW/TMT+Nrk5aM2KuUp9FugZ0QI7DmPSmsx74XhUGasj+zFrif
 6IGkVl6m/KYHoR/8bAJO64+ROgJkBb4q/qAGRbk4n0uFOiKXZ/3+prLUxBGQPbxgUYm9hKYbUxG
 5CRBP3Qy09Sri1ZSdNja3zgzLlls5REkrdiJ3MSyWkwaZdpGV9QVn6T8GDfa46EeU07Se4VXObI
 5XlpJDepglV7pWI5qSZ96ttUqHZHhzyNALY71nW8gxNg8/EsEyyiAGBE9nCznNE7bsLgqICqSax
 udtgohn4Sp/Z9JBPHJrOBu77pogze4r0L9Zqq+sOr5F626A4OY29PzBoQ/Yd7qkgf99osGeuy0h
 aGX2JJOB5PlCzYRNLIy/VobZ1BPfewgdAVY2Cy+KhZAkClbmWP09GWfGsBUGJ6p1FR+h+LENrgM
 9OLnUg60RwWlz+tdKjsbWqjzrjJQDRvRC9R6xuHqmMvWGIn+xzv/yO07SgkHwqe+jVSNCZbrO7Y
 /McITjejvU+aG0EYCrxi6MYabCpJeTYA36K8B0Qe/gNnF8ah2vgWBk6GfPMo/2fCcpVCkWlYtzG
 UWd4jc9+tON9C16NQ6DaNyo4NdnKS6g=
X-Received: by 2002:a05:6512:3182:b0:5c1:4a64:ca27 with SMTP id
 2adb3069b0e04-5c5808e48femr784672e87.6.1797766996602; 
 Sun, 20 Dec 2026 03:43:16 -0800 (PST)
Received: from illania.lan ([2a09:87c0:13:122b::29b])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4ada2e91sm11405041fa.12.2026.12.20.03.43.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 03:43:16 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, michal.simek@amd.com,
 dario.binacchi@amarulasolutions.com, michael@amarulasolutions.com,
 jbx6244@gmail.com, aford173@gmail.com, Illia Novikov <illania22@gmail.com>
Subject: [PATCH 3/3] configs: bitmain_antminer_s9: enable SPL NAND boot
Date: Sun, 20 Dec 2026 11:42:37 +0000
Message-ID: <20261220114237.267034-4-illania22@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220114237.267034-1-illania22@gmail.com>
References: <20261220114237.267034-1-illania22@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 16:49:59 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,UPPERCASE_50_75,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable SPL NAND boot options for the Antminer S9 defconfig.

Signed-off-by: Illia Novikov <illania22@gmail.com>
Tested-by: Illia Novikov <illania22@gmail.com>
---
 configs/bitmain_antminer_s9_defconfig | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/configs/bitmain_antminer_s9_defconfig b/configs/bitmain_antminer_s9_defconfig
index 702802822b7..5f901f8a14e 100644
--- a/configs/bitmain_antminer_s9_defconfig
+++ b/configs/bitmain_antminer_s9_defconfig
@@ -32,6 +32,7 @@ CONFIG_FIT=y
 CONFIG_FIT_SIGNATURE=y
 CONFIG_FIT_VERBOSE=y
 CONFIG_LEGACY_IMAGE_FORMAT=y
+CONFIG_NAND_BOOT=y
 CONFIG_BOOTDELAY=3
 CONFIG_USE_PREBOOT=y
 CONFIG_SYS_PBSIZE=2075
@@ -40,6 +41,7 @@ CONFIG_CLOCKS=y
 CONFIG_SPL_MAX_SIZE=0x30000
 CONFIG_SPL_SYS_MALLOC=y
 CONFIG_SPL_SYS_MALLOC_SIZE=0x2000000
+CONFIG_SPL_NAND_SUPPORT=y
 CONFIG_HUSH_PARSER=y
 CONFIG_SYS_PROMPT="antminer> "
 CONFIG_SYS_MAXARGS=32
@@ -78,6 +80,7 @@ CONFIG_ENV_RELOC_GD_ENV_ADDR=y
 CONFIG_BOOTP_SERVERIP=y
 CONFIG_NET_RANDOM_ETHADDR=y
 CONFIG_SPL_DM_SEQ_ALIAS=y
+CONFIG_SPL_OF_TRANSLATE=y
 CONFIG_BOOTCOUNT_LIMIT=y
 CONFIG_DFU_TIMEOUT=y
 CONFIG_DFU_MMC=y
@@ -85,10 +88,13 @@ CONFIG_FPGA_XILINX=y
 CONFIG_FPGA_ZYNQPL=y
 CONFIG_MMC_SDHCI=y
 CONFIG_MMC_SDHCI_ZYNQ=y
-CONFIG_MTD_RAW_NAND=y
 CONFIG_NAND_ZYNQ=y
 CONFIG_NAND_ZYNQ_USE_BOOTLOADER1_TIMINGS=y
+CONFIG_SYS_NAND_BLOCK_SIZE=0x20000
 CONFIG_SYS_NAND_ONFI_DETECTION=y
+CONFIG_SYS_NAND_PAGE_SIZE=0x800
+CONFIG_SYS_NAND_U_BOOT_LOCATIONS=y
+CONFIG_SYS_NAND_U_BOOT_OFFS=0x80000
 CONFIG_MII=y
 CONFIG_ZYNQ_GEM=y
 CONFIG_DEBUG_UART_ZYNQ=y
-- 
2.56.1

