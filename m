Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927DE606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 17:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s1MfosAI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3UFSkP3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5FB284052F;
	Sun, 27 Dec 2026 17:45:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qcld7k458Bco; Sun, 27 Dec 2026 17:45:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 42E9940536
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798393528;
	b=JOvlOjpzV9XlaaQs0ies2u2cGTt/yAbAmKbHtv9KENDIrBoYjjquJjHhk6WMEUK5oAwJ
	 Fbe5VB+xzuiRdFfHT4t8ZTlvGH21yyVpg/SvFxWq9QL6hLz5eCfW0qxGTQYUl/JbBn2am
	 bFoMGilL5ulr6iXPBnvLxiLdxri7yGrOT2XfjwTjxLpd8EdpA41VzMSz1A20qL9eXNgxI
	 o9nzz3IW4ZzsyOKBn9RCxC8xjFpY7njz5xGIrC39QQtbJ8alkfViGSMHeuZbxNLGJoDoB
	 rULZ5oGYGzpM1Bdp7RlvmIup+withwwUDF2JvXOhvyVWs461dlkWyuFM84Zti4MSNDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798393528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XcQ4meNI1ug5ENbXG7Wit58vzC/7m1iDLkHaFXkbfuk=;
	b=tdYZgPIpFtXo74crrapNm+by6n2z4G5teGzwWHohG9RBLutAXgeESgvz/0gOGbqzYmUn
	 silZA/OfvGIJjvOD9QOxMUMRVonthGKq60BnwXKWCx2DeFi+wnQNpnXxvkkhfGoQfBrGD
	 L/PunaVCskJ068wGIcJ9kvyaGJMzq6tDsDSuli2NP869p3SFHv2RdZuf4ViDozLvngHxI
	 mzKqP7OIba84B4fzJGtHwzy0nXSNWTLLEnMIhaWRTSknYdaD0z9EQ/EIyFwV1G+wkc0uj
	 eK/7AvdYLiC2d473yWGl3ohHgwk0KEcQkaV0rNdhnh7pu0FPEMgpsa/n8Dj0kpzYeBQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798393528;
	bh=XcQ4meNI1ug5ENbXG7Wit58vzC/7m1iDLkHaFXkbfuk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=s1MfosAIHNAZo8QahTiNLLteh9eXlF609XxXd81xAhZyMlRGoZuETc3i1QL8gQT/S
	 M4KeKk9Rai05/s2M+GYuHQFT+4af/+kMusKS14MOqZCV36tfLEzE4901In3pxvmj3A
	 jeHGUrGgUObWc3yphzEdEd58JLuu0X0cBH7e3r40NK6e1zZA1/aaQrTPF30c3Qr9w9
	 /ofcgrotMYtQ9Grg+wlyUOb2lBlPVmoEcoZvp7qrcgqzw89cxYI4NfmBVxmj9U4Ico
	 JLkrBD5DqzfWezHDdCxKhb2rqsPWRV9NjT6nX/Fno2WQbAh42AP8wERjakGUz/5EcL
	 gf99gvlnKYGIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 42E9940536;
	Sun, 27 Dec 2026 17:45:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F1831A0F
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 17:25:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D76F740095
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 17:25:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rf_VLRv-vdti for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 17:25:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A452F4007B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=nassim.hamamid.dev@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=l3UFSkP3
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A452F4007B
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 17:25:16 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso3404069f8f.3
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 09:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798392314; x=1798997114;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XcQ4meNI1ug5ENbXG7Wit58vzC/7m1iDLkHaFXkbfuk=;
 b=l3UFSkP3w22ExI3bz7q6oJOfPuh0RUbj26P26ufvey/jarHIfiwjMFxqid70XQ3g38
 a1GTnI15IJE1krU4UQlfbEExwbWgLWUjipTm0NNJRwSba9FXgTaxLeqVVwLo32qhSw5U
 qm/EdQ+TIJX3SmPmbDWDE6P6bW7+pQf7f+uJFEgMwNGyxEpRyXOvZUpWV/7Ok3PGOfww
 8A+BKsxiap/BZjbpNgiM3gwgI1J+kHPA+hnUMrDy03Ak5Zv5ErEX2Y5wuljFxpI0KLj0
 R2cRqIon4eX43It4QTDNT2/YRI++xnMCYHknktdyJTg0CjfIy0Ud7iBu6eGyUUFa+xLN
 K4vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798392314; x=1798997114;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XcQ4meNI1ug5ENbXG7Wit58vzC/7m1iDLkHaFXkbfuk=;
 b=OZPK9LobuLDLnhlyNPC4iuy/HZKkGJw4glmltQncDfBtLNzDoRKsTQyWrwktuuPf3t
 JeUjzN2wd5knNXAOU7CA1jLp4odMdFeU9vNLorBP5OyFXBo0RPImPMEcpY0wO3QzTuda
 RQJqNu9A2iGgfn9hPjdK128xdQpIvgRdpwk/Mi2/M+OlcXZwYOUjkF83oJgc7dz+3dLP
 /32xnJ3XufbRPGd+6ppbUKh3XsleOkJJsVEvRTRqSdU+RzB9AzRt9KCC3X35UlYsLafF
 IukC99nPmZmpUXrSRDYBcTiEWLI2WxwJWI0j2AVxrxWJGh6a2ktqbzdir12VH6w96rwC
 tG+A==
X-Gm-Message-State: AB4q+uHedBwYmTzctoWRZ5Bnt+AvhLUdAyJmYxCxNqaGdADUPbqJe4ol
 oD5rjFzQfQ8eN/eNzaRqQq/11aX8U1pBtAIPDaMDLtXp5EB5lkPFRPySoDQtVw==
X-Gm-Gg: AZFdTZdVPZZRNMcbeE4Gk+/pKYAWmb0TDrJRGAAuwk4xsEgo1fFOUOYDlKoVd3BMKk2
 0cv6ZliFrmhz1PlAF8mTNfMpFAxYLsCgTaqKCzvr85MsGg/6Lr46qcISmHDPEOxhwqNM7xdnK7m
 AMA1QePSTV9Ad9lfFHv8LfcU4Jihd0ems9A+a6sh7NoIh2b72wVA0TWQJfICuo0n509pWfRmjWG
 DHAWjfGLkSTEB1HEklHitE4XZid/2pZmc6mdeSuwpILcKGK2dqaQtjy1eL3Yqt+MabcaliwxHfx
 OLaLEFdUH4kz+UyZPv8wnXamvqoaau1lIycsTrVuvLT5ZbApSB9JW9OfKqrk9InDVPgCvvzbYn6
 sH5j7A1HwFszxMCR3b44m7O2KGyFCO9bQlaubxZbnbgB3tcriCOYMGjxM+V9WjzHBBZiLA1csIA
 8/QbckzC5QelAxiLzTbU326sjWGvnlaEz5MSH5BMyZJfD+ynS2sQzl2u0gGWrBk5/j+kky1eavI
 Qz6foqcgzszQG9mwf/Ex1yFxDhoeD2MiTpTh2tG8eZLKGXuFgFN9auh2/vXwyHLyK4jjnCgQQ2n
 lXnxFK/xjtxUJ7pcWtmdtSLK+1g1lKhdX27ocuhQS5etG4Myndnrj7+ZbRhNmKRGlwiU4y9BJg=
 =
X-Received: by 2002:adf:d02a:0:b0:4ef:d9f4:d50 with SMTP id
 ffacd0b85a97d-4f00dc014camr24291868f8f.25.1798392314297; 
 Sun, 27 Dec 2026 09:25:14 -0800 (PST)
Received: from DESKTOP-LU944SN.Home ([90.204.177.254])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm34758844f8f.7.2026.12.27.09.25.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 09:25:13 -0800 (PST)
From: Nassim Hamamid <nassim.hamamid.dev@gmail.com>
To: u-boot@lists.u-boot-project.org,
	trini@konsulko.com
Cc: aristo.chen@canonical.com, frieder.schrempf@kontron.de,
 alchark@flipper.net, Nassim Hamamid <nassim.hamamid.dev@gmail.com>
Subject: [PATCH] test: boot: Do not leave a static bootdev order in bootstd
Date: Sun, 27 Dec 2026 17:24:09 +0000
Message-ID: <20261227172410.151647-1-nassim.hamamid.dev@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:45:25 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several bootflow tests point the bootdev order of bootstd at a static
array and only restore the original one at the end. If a check fails in
between, the test returns early, bootstd_remove() frees the static array
and dlmalloc aborts the whole run:

  common/dlmalloc.c:767: do_check_chunk: Assertion `(char*)p + sz <= (char*)top' failed.

Add run_command_with_bootdev_order(), which sets the order only while a
command runs, and use it for each scan.

Signed-off-by: Nassim Hamamid <nassim.hamamid.dev@gmail.com>
---
To reproduce on main: in bootflow_bls_prefix(), change the expected
"(1 bootflow, 1 valid)" to "(2 bootflows, 2 valid)" and run
  ./u-boot -T -c "ut bootstd bootflow_bls_prefix"
Without this patch it aborts in dlmalloc; with it the test reports the
failure and the run goes on.

 test/boot/bootflow.c | 128 ++++++++++++++++++-------------------------
 1 file changed, 54 insertions(+), 74 deletions(-)

diff --git a/test/boot/bootflow.c b/test/boot/bootflow.c
index 2278453ca4d..bc3f4a103cf 100644
--- a/test/boot/bootflow.c
+++ b/test/boot/bootflow.c
@@ -742,26 +742,50 @@ static int bootflow_cmd_boot(struct unit_test_state *uts)
 }
 BOOTSTD_TEST(bootflow_cmd_boot, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
 
+/**
+ * run_command_with_bootdev_order() - Run a command with another bootdev order
+ *
+ * The original order is restored afterwards, since bootstd frees it on removal
+ *
+ * @order: Bootdev order to use while running @cmd
+ * @cmd: Command to run, e.g. "bootflow scan"
+ * Returns the result of run_command(), or -ve on error
+ */
+static int run_command_with_bootdev_order(const char **order, const char *cmd)
+{
+	struct bootstd_priv *std;
+	const char **old_order;
+	int ret;
+
+	ret = bootstd_get_priv(&std);
+	if (ret)
+		return ret;
+	old_order = std->bootdev_order;
+	std->bootdev_order = order;
+	ret = run_command(cmd, 0);
+	std->bootdev_order = old_order;
+
+	return ret;
+}
+
 /**
  * prep_mmc_bootdev() - Set up an mmc bootdev so we can access other distros
  *
- * After calling this function, set std->bootdev_order to *@old_orderp to
- * restore normal operation of bootstd (i.e. with the original bootdev order)
+ * Use run_command_with_bootdev_order() with the order returned in *@orderp to
+ * scan the requested device
  *
  * @uts: Unit test state
  * @mmc_dev: MMC device to use, e.g. "mmc4". Note that this must remain valid
- *	in the caller until
+ *	in the caller until the scan is done
  * @bind_cros: true to bind the ChromiumOS and Android bootmeths
- * @old_orderp: Returns the original bootdev order, which must be restored
+ * @orderp: Returns the bootdev order to use, which includes @mmc_dev
  * Returns 0 on success, -ve on failure
  */
 static int prep_mmc_bootdev(struct unit_test_state *uts, const char *mmc_dev,
-			    bool bind_cros_android, const char ***old_orderp)
+			    bool bind_cros_android, const char ***orderp)
 {
 	static const char *order[] = {"mmc2", "mmc1", NULL, NULL};
 	struct udevice *dev, *bootstd;
-	struct bootstd_priv *std;
-	const char **old_order;
 	ofnode root, node;
 
 	order[2] = mmc_dev;
@@ -791,11 +815,7 @@ static int prep_mmc_bootdev(struct unit_test_state *uts, const char *mmc_dev,
 					"android", 0, ofnode_null(), &dev));
 	}
 
-	/* Change the order to include the device */
-	std = dev_get_priv(bootstd);
-	old_order = std->bootdev_order;
-	std->bootdev_order = order;
-	*old_orderp = old_order;
+	*orderp = order;
 
 	return 0;
 }
@@ -811,20 +831,13 @@ static int prep_mmc_bootdev(struct unit_test_state *uts, const char *mmc_dev,
 static int scan_mmc_bootdev(struct unit_test_state *uts, const char *mmc_dev,
 			    bool bind_cros)
 {
-	struct bootstd_priv *std;
-	struct udevice *bootstd;
-	const char **old_order;
+	const char **order;
 
-	ut_assertok(prep_mmc_bootdev(uts, mmc_dev, bind_cros, &old_order));
+	ut_assertok(prep_mmc_bootdev(uts, mmc_dev, bind_cros, &order));
 
-	ut_assertok(run_command("bootflow scan", 0));
+	ut_assertok(run_command_with_bootdev_order(order, "bootflow scan"));
 	ut_assert_console_end();
 
-	/* Restore the order used by the device tree */
-	ut_assertok(uclass_first_device_err(UCLASS_BOOTSTD, &bootstd));
-	std = dev_get_priv(bootstd);
-	std->bootdev_order = old_order;
-
 	return 0;
 }
 
@@ -838,23 +851,16 @@ static int scan_mmc_bootdev(struct unit_test_state *uts, const char *mmc_dev,
  */
 static int scan_mmc_android_bootdev(struct unit_test_state *uts, const char *mmc_dev)
 {
-	struct bootstd_priv *std;
-	struct udevice *bootstd;
-	const char **old_order;
+	const char **order;
 
-	ut_assertok(prep_mmc_bootdev(uts, mmc_dev, true, &old_order));
+	ut_assertok(prep_mmc_bootdev(uts, mmc_dev, true, &order));
 
-	ut_assertok(run_command("bootflow scan", 0));
+	ut_assertok(run_command_with_bootdev_order(order, "bootflow scan"));
 	/* Android bootflow might print one or two 'ANDROID:*' logs */
 	ut_check_skipline(uts);
 	ut_check_skipline(uts);
 	ut_assert_console_end();
 
-	/* Restore the order used by the device tree */
-	ut_assertok(uclass_first_device_err(UCLASS_BOOTSTD, &bootstd));
-	std = dev_get_priv(bootstd);
-	std->bootdev_order = old_order;
-
 	return 0;
 }
 
@@ -914,13 +920,13 @@ BOOTSTD_TEST(bootflow_cmd_menu, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
 static int bootflow_scan_menu(struct unit_test_state *uts)
 {
 	struct bootstd_priv *std;
-	const char **old_order, **new_order;
+	const char **order;
 	char prev[4];
 
 	/* get access to the current bootflow */
 	ut_assertok(bootstd_get_priv(&std));
 
-	ut_assertok(prep_mmc_bootdev(uts, "mmc4", false, &old_order));
+	ut_assertok(prep_mmc_bootdev(uts, "mmc4", false, &order));
 
 	if (IS_ENABLED(CONFIG_BOOTMETH_BLS)) {
 		/* Add keypresses to move to and select the third one in the list */
@@ -937,9 +943,7 @@ static int bootflow_scan_menu(struct unit_test_state *uts)
 		ut_asserteq(2, console_in_puts(prev));
 	}
 
-	ut_assertok(run_command("bootflow scan -lm", 0));
-	new_order = std->bootdev_order;
-	std->bootdev_order = old_order;
+	ut_assertok(run_command_with_bootdev_order(order, "bootflow scan -lm"));
 
 	ut_assert_skip_to_line("No more bootdevs");
 	ut_assert_nextlinen("--");
@@ -956,9 +960,7 @@ static int bootflow_scan_menu(struct unit_test_state *uts)
 	prev[1] = '\0';
 	ut_asserteq(1, console_in_puts(prev));
 
-	std->bootdev_order = new_order; /* Blue Monday */
-	ut_assertok(run_command("bootflow scan -lm", 0));
-	std->bootdev_order = old_order;
+	ut_assertok(run_command_with_bootdev_order(order, "bootflow scan -lm"));
 
 	ut_assertnull(std->cur_bootflow);
 	ut_assert_skip_to_line("(%d bootflows, %d valid)",
@@ -975,13 +977,13 @@ BOOTSTD_TEST(bootflow_scan_menu, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
 static int bootflow_scan_menu_boot(struct unit_test_state *uts)
 {
 	struct bootstd_priv *std;
-	const char **old_order;
+	const char **order;
 	char prev[4];
 
 	/* get access to the current bootflow */
 	ut_assertok(bootstd_get_priv(&std));
 
-	ut_assertok(prep_mmc_bootdev(uts, "mmc4", false, &old_order));
+	ut_assertok(prep_mmc_bootdev(uts, "mmc4", false, &order));
 
 	if (IS_ENABLED(CONFIG_BOOTMETH_BLS)) {
 		/* Add keypresses to move to and select the third one in the list */
@@ -998,8 +1000,8 @@ static int bootflow_scan_menu_boot(struct unit_test_state *uts)
 		ut_asserteq(2, console_in_puts(prev));
 	}
 
-	ut_assertok(run_command("bootflow scan -lmb", 0));
-	std->bootdev_order = old_order;
+	ut_assertok(run_command_with_bootdev_order(order,
+						   "bootflow scan -lmb"));
 
 	ut_assert_skip_to_line("(%d bootflows, %d valid)",
 			       2 + IS_ENABLED(CONFIG_BOOTMETH_BLS),
@@ -1554,14 +1556,6 @@ BOOTSTD_TEST(bootflow_android_image_v2, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
 static int bootflow_efi(struct unit_test_state *uts)
 {
 	static const char *order[] = {"mmc1", "usb", NULL};
-	struct bootstd_priv *std;
-	struct udevice *bootstd;
-	const char **old_order;
-
-	ut_assertok(uclass_first_device_err(UCLASS_BOOTSTD, &bootstd));
-	std = dev_get_priv(bootstd);
-	old_order = std->bootdev_order;
-	std->bootdev_order = order;
 
 	/* disable ethernet since the hunter will run dhcp */
 	test_set_eth_enable(false);
@@ -1571,7 +1565,7 @@ static int bootflow_efi(struct unit_test_state *uts)
 
 	bootstd_reset_usb();
 
-	ut_assertok(run_command("bootflow scan", 0));
+	ut_assertok(run_command_with_bootdev_order(order, "bootflow scan"));
 	ut_assert_skip_to_line(
 		"Bus usb@1: 5 USB Device(s) found");
 
@@ -1614,8 +1608,6 @@ static int bootflow_efi(struct unit_test_state *uts)
 
 	ut_assert_console_end();
 
-	ut_assertok(bootstd_test_drop_bootdev_order(uts));
-
 	return 0;
 }
 BOOTSTD_TEST(bootflow_efi, UTF_CONSOLE);
@@ -1994,9 +1986,6 @@ static int bootflow_bls_prefix(struct unit_test_state *uts)
 {
 	static const char *order[] = {NULL, NULL};
 	const char *mmc_dev = "mmc11";
-	struct bootstd_priv *std;
-	struct udevice *bootstd;
-	const char **old_order;
 	ofnode root;
 	ofnode node;
 
@@ -2011,15 +2000,10 @@ static int bootflow_bls_prefix(struct unit_test_state *uts)
 	ut_assert(ofnode_valid(node));
 	ut_assertok(lists_bind_fdt(gd->dm_root, node, NULL, NULL, false));
 
-	/* Change the device and bootmeth order */
-	ut_assertok(uclass_first_device_err(UCLASS_BOOTSTD, &bootstd));
-	std = dev_get_priv(bootstd);
-	old_order = std->bootdev_order;
-	std->bootdev_order = order;
-
+	/* Change the bootmeth order, and scan only the requested device */
 	ut_assertok(bootmeth_set_order("bls"));
 
-	ut_assertok(run_command("bootflow scan", 0));
+	ut_assertok(run_command_with_bootdev_order(order, "bootflow scan"));
 	ut_assert_console_end();
 
 	ut_assertok(run_command("bootflow list", 0));
@@ -2049,7 +2033,7 @@ static int bootflow_bls_prefix(struct unit_test_state *uts)
 	 * bootmeth_priv: the bootflow is shallow-copied into the bootflow list,
 	 * leaving the iterator's temporary and the stored copy sharing it.
 	 */
-	ut_assertok(run_command("bootflow scan", 0));
+	ut_assertok(run_command_with_bootdev_order(order, "bootflow scan"));
 	ut_assert_console_end();
 	ut_assertok(run_command("bootflow select 0", 0));
 	ut_assert_console_end();
@@ -2068,9 +2052,6 @@ static int bootflow_bls_prefix(struct unit_test_state *uts)
 	ut_assert_nextline("Boot failed (err=-22)");
 	ut_assert_console_end();
 
-	/* Restore the order used by the device tree */
-	std->bootdev_order = old_order;
-
 	return 0;
 }
 BOOTSTD_TEST(bootflow_bls_prefix, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
@@ -2083,7 +2064,7 @@ static int bootstd_images(struct unit_test_state *uts)
 	const struct bootflow_img *img;
 	const struct bootflow *bflow;
 	struct bootstd_priv *std;
-	const char **old_order;
+	const char **mmc_order;
 	struct udevice *dev;
 	ofnode root, node;
 	ulong data, len;
@@ -2092,7 +2073,7 @@ static int bootstd_images(struct unit_test_state *uts)
 	/* get access to the current bootflow */
 	ut_assertok(bootstd_get_priv(&std));
 
-	ut_assertok(prep_mmc_bootdev(uts, "mmc4", true, &old_order));
+	ut_assertok(prep_mmc_bootdev(uts, "mmc4", true, &mmc_order));
 
 	/* bind mmc5 too, for cros */
 	root = oftree_root(oftree_default());
@@ -2100,10 +2081,9 @@ static int bootstd_images(struct unit_test_state *uts)
 	ut_assert(ofnode_valid(node));
 	ut_assertok(lists_bind_fdt(gd->dm_root, node, &dev, NULL, false));
 
-	std->bootdev_order = order;
-	ut_assertok(run_command("bootflow scan", 0));
+	/* the order from prep_mmc_bootdev() lacks mmc5, so use our own */
+	ut_assertok(run_command_with_bootdev_order(order, "bootflow scan"));
 	ut_assert_console_end();
-	std->bootdev_order = old_order;
 
 	ut_assertok(run_command("bootflow list", 0));
 	ut_assert_skip_to_line("(%d bootflows, %d valid)",
-- 
2.53.0

