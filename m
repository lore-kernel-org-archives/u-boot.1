Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A739606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tPSz3EiJ;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=qwUYew9S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA44F60720;
	Tue, 29 Dec 2026 22:39:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nDgVLTG4a8ch; Tue, 29 Dec 2026 22:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E2E5C60707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583995;
	b=kChXt9LUg53s736X+CePKPmIvI7kPUk9sNmYLzxFf+yhAmmf09TLFNMzqTcBBtaFi8lJ
	 gRVE1Q2J9VJ5ft3Tg7lERmZkwbFEc297wS2AdLkS7wm0w6XBVwu9j5ACXr8pMN0Kd5Rug
	 u7QUahe9zxlGKTmKjXMm/mH8SwPl6XFiemaUGYoUtv4IZJJfnaI7nQtXK5RToIHeY7Ym1
	 k+mGLcoXvQZ/9SY0+KCLq1z7XR+YlC9S5z3wIzyyyiZzQUW0A5UzVLSTEpQimLGNHj/Lk
	 2xXkkpay9zCxZaDskB1+BiLV1AdCxFQlk1vlOEXWpeiky+FgihjR3V7h1RtpmlQ/o2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583995;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=QBy9JxQMybQDkKTgsoTF4vP2vJGWOrxFPAW3Ao28DnA=;
	b=Jqq5cQaKbFd12xbZ45YyuA4wFLOjhaoU95FgiD/BLlwMKUv1BUqpAtv1zBscoMFMtCBZ
	 4bf5oPkSYwHE+mW8WHeOPF/o+oTKbjM46krYF4eqY5zZ5BNpyVlvx97E6dhSrzgfdfjHP
	 F/Ov7R4K052FmTsMory0yTBikBTzGuZ5WjMsZaoDB6H+HeceTi3VXejDvnR0iEXbctGmY
	 1rv5M8jK8DNeJjtN/eGjtGA4mCCO/xsTjoV4U/4Trnwzsk2zmKZsnUAinFNaUzVYUe6oZ
	 ZNyic88sq+TMPBNLnyeB0HSGI/2q7UGeo8zNn1O2o5H9LAlZVOgEpHVSS3Nxigwvpcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798583995;
	bh=QBy9JxQMybQDkKTgsoTF4vP2vJGWOrxFPAW3Ao28DnA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tPSz3EiJyDP1PQuNEaz47uked17gznVhD/H4Jml/TcVkDdJFCUoU8K2lCrprUKKbG
	 6tNomcawKRMBCqWveSCrX3lzWsf/gE4UhjJFBZajCM0+dE+OT8kEQqR1/ksm0XQLBz
	 SLOgemH2s2uIoAFVrdjVyORAdrmN+7ktRrU0yZtzsToGspBGVOkY1kdTXxbKmvLorf
	 WowPCrflcLyvOgxiTfisAGp/Yyk0/dhjo+U6N5txLQJiHwlpcW9rVFwe2j3f0f/Z33
	 xMKsDB5f3cX7iLd7skNf69bKmURJ4uq4xSt1PDy2L8lq9IZ+gLXPgfErSdD0JXuOfh
	 rVNxVUlD4yyZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E2E5C60707;
	Tue, 29 Dec 2026 22:39:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CC883F3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F2FE840127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CHRFcWDeFDWh for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3347940087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1030"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=qwUYew9S
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com
 [IPv6:2607:f8b0:4864:20::1030])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3347940087
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:48 +0000 (UTC)
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3bb73409ab1so4453490a91.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583988; x=1799188788;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QBy9JxQMybQDkKTgsoTF4vP2vJGWOrxFPAW3Ao28DnA=;
 b=qwUYew9SLY37K89uaQ8OPsGUJAF7IVEl06u4feDj3yRXfJP98T6L7ntNg8Ov/DFr47
 T8fMvli9HWMtuVk63oAKBLfZpXMNg+JXpDeZhejoykFxG7MhUJM2b0R6Nx+qb+S48jV+
 7C+9HvYHUHEgec20WHBdDkZ2e4ED1Jee170hJC/C3TFrWRqz3bEiZWm8svHtADVleUht
 g/shdu770rZM5z6bHeJJI4ZtcU1ZB44Ju/3QUyyz+a7gZrZkY6cc3uDYBvvaF8dx11Ha
 B9gHccI6S0mY1zF1YWUaMoXrBb54oe9IyMqT5bV3o1ix0gKvok8AHxd4IbcIjwyX3uHp
 rHAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583988; x=1799188788;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QBy9JxQMybQDkKTgsoTF4vP2vJGWOrxFPAW3Ao28DnA=;
 b=cMyxSfhFQQiQPttCZkWC+lphVVtIWII4SNUtvvAcsx2pLsJlNQBFUXeMRQElDTniqV
 Kq9dYD7gmfPIKI91DXVL6dcQh1DCHbQDu8+n63nPdlcstLggElqg8Da9puFBhpkqTuaj
 nTZ3lFvpnIuZpw0DO57gJnWlRyLbcoTJzA7n2oG02ORSy8Gtzwu7PdJ0icHta61Q4RSc
 jVWVif9+1Dj9S+4GIrVvXzLTVpDzHNTC6EeN1e4w+Cnqew2nJn5mX7xBDBKmC+KDWVoV
 ZNE4vv/tEiGuFIEhpVx4W3gVR6HJbR2eej/W+nh4nuom0sphlHlpMfs9Ku1WMjmRrVLQ
 orJA==
X-Gm-Message-State: AB4q+uHYnn7QZzF/cIv8cwXdmsHKrXLKdICFUll/p229FRJXoSvuNw6O
 w0Qk5SD8oxdxFfRN3mIBnfkF3SfShLM/34hTOllknZAJrMl7e+eZO3VBNCXI62KsRQw=
X-Gm-Gg: AZFdTZc+59raFKq1u+PWJ8lWlXSgDKFIxa0UbqWOSXiBFFHe6KQAy48JsZ8khCUOgnW
 +FoPzTVAZtaVyK+32iHAHBPjK44i4/6vC+bypC0v93HAq9YONSrPr1uMosV7yf+D3NTo6/XSB5W
 AWVsdZxAdEnk7Jio3lv1Jw+BracPgiyP0+Wn09hWIEkQipu+hI7AjqimaFemWnN9Bw3JfsUvpVZ
 3AJ/qPS05MciZeGpG9N5R4T3BuZQ2pucqeZ449lNjGFj3uEvObM1ggGMh/Hv5dvlUN5IfGodL8P
 tF+TeE0IK0lffDjAYpxPvWFFZ133+9cl/NJhfvkrMMKyu37iSUGKDvKID5n6nrgp+WR8qFCfXJ1
 I0Nl8/NeAKjh2xIK6PY3OGzcPYcrk+WUzkOvEyYqx8KKkvhosV2QgJT7OU7KZuRcqlLGaeLDssW
 9FmVB7TdeFqPB8LMeng6K7kvbHCVPze0mwWP9/BFWzPBg+nKYnlPOasu+YnWPyG787zJlVkSDxV
 CHcalK4jTlXJhZmseNuFIp85K2wQ+IaApB5GqVnAxRMPrBB6iQQia87sSS5JCCoLky86gmq0QOO
 LH6QqiTf8J+vHQU6PyI8hfpmEswp1iFCn8bjraNWhqh2qelBvDzc4LJJ/9K9U+7Jjd0Qv7dAHTL
 i4BPetIlOMvWpbsvEb3y+eXoJ8Wsfvzg=
X-Received: by 2002:a17:90b:4d83:b0:3bb:c9da:522a with SMTP id
 98e67ed59e1d1-3bbc9da53edmr19099250a91.56.1798583987994; 
 Tue, 29 Dec 2026 14:39:47 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:47 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 14:39:37 -0800
Subject: [PATCH RFC next 07/10] net: add dhcp6_run()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bootstd-dhcp6-v1-7-14ff35b30222@wkennington.com>
References: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
In-Reply-To: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Igor Velkov <iav@iav.lv>, 
 "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>, 
 Yuxiao Zhang <yuxiaozhang@google.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Peng Fan <peng.fan@nxp.com>, 
 Vincent Jardin <vjardin@free.fr>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Denis Mukhin <dmukhin@ford.com>, Alexander Koch <akoch@initse.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add dhcp6_run() as the DHCPv6 counterpart of dhcp_run(), sharing the
autoload/autostart save-and-restore logic so bootstd bootmeths can run
DHCPv6 under either the legacy or lwIP network stack without directly
invoking CLI commands.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 cmd/net.c            |  4 ++--
 include/net-common.h | 26 ++++++++++++++++++++++++++
 net/lwip/dhcp6.c     |  2 +-
 net/net-common.c     | 33 ++++++++++++++++++++++++++-------
 4 files changed, 55 insertions(+), 10 deletions(-)

diff --git a/cmd/net.c b/cmd/net.c
index 0f0b2386d87..3a4eb1f875a 100644
--- a/cmd/net.c
+++ b/cmd/net.c
@@ -111,8 +111,8 @@ U_BOOT_CMD(
 #endif
 
 #if defined(CONFIG_CMD_DHCP6)
-static int do_dhcp6(struct cmd_tbl *cmdtp, int flag, int argc,
-		    char *const argv[])
+int do_dhcp6(struct cmd_tbl *cmdtp, int flag, int argc,
+	     char *const argv[])
 {
 	int i;
 	int dhcp_argc;
diff --git a/include/net-common.h b/include/net-common.h
index 427e23a8e44..a30a0dc18ff 100644
--- a/include/net-common.h
+++ b/include/net-common.h
@@ -538,6 +538,32 @@ int dhcp_run(ulong addr, const char *fname, bool autoload);
  */
 int do_dhcp(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[]);
 
+/**
+ * dhcp6_run() - Run DHCPv6 on the current ethernet device
+ *
+ * This is the DHCPv6 counterpart of dhcp_run(). It handles the autoload and
+ * autostart variables in the same way.
+ *
+ * @addr: Address to load the file into (0 if @autoload is false)
+ * @fname: Filename of file to load (NULL if @autoload is false or to use the
+ * boot file offered by the server)
+ * @autoload: true to load the file, false to just get the network IP
+ * Return: 0 if OK, -ENOMEM on allocation failure, -EINVAL if updating the
+ * environment failed, -ENOENT if DHCPv6 or the download failed
+ */
+int dhcp6_run(ulong addr, const char *fname, bool autoload);
+
+/**
+ * do_dhcp6 - Run the dhcp6 command
+ *
+ * @cmdtp: Unused
+ * @flag: Command flags (CMD_FLAG_...)
+ * @argc: Number of arguments
+ * @argv: List of arguments
+ * Return: result (see enum command_ret_t)
+ */
+int do_dhcp6(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[]);
+
 /**
  * tftpb_run() - Download via TFTP without automatically booting the image
  *
diff --git a/net/lwip/dhcp6.c b/net/lwip/dhcp6.c
index 034a76442ef..08a53ab4e82 100644
--- a/net/lwip/dhcp6.c
+++ b/net/lwip/dhcp6.c
@@ -852,7 +852,7 @@ static int dhcp6_http_override(char *url, size_t size, const char *filename)
 	return 0;
 }
 
-static int do_dhcp6(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
+int do_dhcp6(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
 	struct net_lwip_ctx net = {};
 	struct dhcp6_client *client;
diff --git a/net/net-common.c b/net/net-common.c
index 85d97cb660c..eadf31b4b4a 100644
--- a/net/net-common.c
+++ b/net/net-common.c
@@ -64,7 +64,8 @@ void net_sntp_set_rtc(u32 seconds)
 	       tm.tm_hour, tm.tm_min, tm.tm_sec);
 }
 
-#if defined(CONFIG_CMD_DHCP) || defined(CONFIG_CMD_TFTPBOOT)
+#if defined(CONFIG_CMD_DHCP) || defined(CONFIG_CMD_DHCP6) || \
+	defined(CONFIG_CMD_TFTPBOOT)
 /* Internal downloads return data to their caller; only commands may boot it. */
 static int netboot_run(int (*command)(struct cmd_tbl *, int, int, char *const []),
 		       int argc, char *const argv[])
@@ -92,18 +93,22 @@ static int netboot_run(int (*command)(struct cmd_tbl *, int, int, char *const []
 
 	return ret ?: (restore ? CMD_RET_FAILURE : CMD_RET_SUCCESS);
 }
-#endif /* defined(CONFIG_CMD_DHCP) || defined(CONFIG_CMD_TFTPBOOT) */
+#endif
 
-#if defined(CONFIG_CMD_DHCP)
-int dhcp_run(ulong addr, const char *fname, bool autoload)
+#if defined(CONFIG_CMD_DHCP) || defined(CONFIG_CMD_DHCP6)
+/* Run a DHCP command with autoload forced on or off, then restore it */
+static int dhcp_run_cmd(int (*command)(struct cmd_tbl *, int, int, char *const []),
+			char *name, ulong addr, const char *fname,
+			bool autoload)
 {
-	char *dhcp_argv[] = {"dhcp", NULL, (char *)fname, NULL};
+	char *dhcp_argv[] = {name, NULL, (char *)fname, NULL};
 	char file_addr[17];
 	const char *autoload_env = env_get("autoload");
 	char *saved_autoload = NULL;
 	int ret, result;
 
-	log_debug("addr=%lx, fname=%s, autoload=%d\n", addr, fname, autoload);
+	log_debug("%s: addr=%lx, fname=%s, autoload=%d\n", name, addr, fname,
+		  autoload);
 	if (autoload_env) {
 		saved_autoload = strdup(autoload_env);
 		if (!saved_autoload)
@@ -120,7 +125,7 @@ int dhcp_run(ulong addr, const char *fname, bool autoload)
 		dhcp_argv[1] = file_addr;
 	}
 
-	result = netboot_run(do_dhcp, !autoload ? 1 : fname ? 3 : 2, dhcp_argv);
+	result = netboot_run(command, !autoload ? 1 : fname ? 3 : 2, dhcp_argv);
 
 	ret = env_set("autoload", saved_autoload);
 	free(saved_autoload);
@@ -134,6 +139,20 @@ int dhcp_run(ulong addr, const char *fname, bool autoload)
 }
 #endif
 
+#if defined(CONFIG_CMD_DHCP)
+int dhcp_run(ulong addr, const char *fname, bool autoload)
+{
+	return dhcp_run_cmd(do_dhcp, "dhcp", addr, fname, autoload);
+}
+#endif
+
+#if defined(CONFIG_CMD_DHCP6)
+int dhcp6_run(ulong addr, const char *fname, bool autoload)
+{
+	return dhcp_run_cmd(do_dhcp6, "dhcp6", addr, fname, autoload);
+}
+#endif
+
 #if defined(CONFIG_CMD_TFTPBOOT)
 static const struct tftp_request_timeout *tftp_request_timeout;
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

