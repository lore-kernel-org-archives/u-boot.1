Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B433606A687
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a4uWEcox;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4+bvEJe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 18CFC80DAC;
	Tue, 15 Dec 2026 00:45:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FH4Odkft_l1n; Tue, 15 Dec 2026 00:45:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5AB4680DA5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295527;
	b=RIVClGIkkWeqkB2s2jA9436JlrTwWjlXK3v6CFxwjY2Xvq0ToUEY88bQj4BvTD+3qSc4
	 ZvNNhh5kQSfOdhcDuBehqF4nmxOS/e0f6vCBVHlaJhyk7GJWUC9Rc7H9kb9+kWBzgQ7E3
	 q1YHEqhQ2quIT//Rx4KJbv9yQATaE004pv/5II7Vs3Jwwk8f+1LkQbDanXvKX5ETlOyCQ
	 tRp/BnvMKGJ6aOX+8dA7Bt70aU7aNDWMEsKBQ6YKGi90jlrT3z870tjvtwRfmxEXkbzVF
	 6NMJdbunTzaA9LOSsHyvem8gTKpdLYL4wlR71kAp1snIPKjvTvWhhDm+rhb810cQSZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=veRF64JJf0aS4oAwSfyDgvaabf6qSF42zrwSyvJxegA=;
	b=cwrqbdCmDS9nTwBBcv1b3BaKokd+35HerZOYQDurAjKCLfkKARmvvXbITDk7YIInUezb
	 3CoVPEkh195YZh+xgpbI9BLH3DODNTVziKIGg6eUWclGw4Mba95l/4tKx3JlJdlGD88q6
	 E2oxoGg+3wxgzEzxQ4j2J4Lp1m1N+zLD8IfvN1P8kzN2RqOcMpUu/xZ9g1SXBqQklMXKD
	 rqCHsQtBK15RXAksoVnRSMZh/5O+RgoVS09LG6jaUFp8zUZjCthwFRmza+XECdSWKsKwA
	 E1QCy/LtKqQV+wNRQYpAIhl4MnUwjqsAs7frccas0x7Qpi3VNoeeZR+e04d1ToK6w4Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4+bvEJe;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295527;
	bh=veRF64JJf0aS4oAwSfyDgvaabf6qSF42zrwSyvJxegA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=a4uWEcoxEUbT8/B3Bh9WzPmegXXq39k2NK94ymAiyybH1yTlf2W+70x/Hr22dwUnZ
	 p8GYGVRod1oZbAcGN+rD54z3OIOAlxhAjNBpDiUYGlmDMa1u655v6Fgvm+iaDhHAqV
	 t/7TcOCc6YKmx1W+Vr4d21Tu1e84rTyuqgSqw70WKR8xPytMSsYoXWgEXSsT/TMKlx
	 aBjlSbzDg+ESuVQCeYM0VctkfbSdWfEWgulrDKxHrQjK+cEipzVCdJUEF5XvbhOp5O
	 9o/IrimZz0YVqrsJKo8XKVVrGXZsG4W/JE5Dqvw+FSAQckazEifI5vZ+yohhckzavJ
	 SCSqDkMjyQGAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5AB4680DA5;
	Tue, 15 Dec 2026 00:45:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A9374372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8F17C80BD1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vdhr6kdWrp6O for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E640E80B89
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=h4+bvEJe
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E640E80B89
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 22EBF402ED;
 Tue, 15 Dec 2026 00:43:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 53CB31F01565;
 Tue, 15 Dec 2026 00:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797295394;
 bh=veRF64JJf0aS4oAwSfyDgvaabf6qSF42zrwSyvJxegA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=h4+bvEJe8Pl7I2xdtwhM0TVMQBkR/RpgGOwYVOhbVMncElueh4W1S4Wac7/0r2ujS
 y4pSw/3v+yWVus/6MjexswkLn3jJCk3AuapFTTPfjzmDfQy+s3logoy8W7a7O3VZHQ
 KvbsTxmt4KFcCSxD+P1RjGxu/ddakuURNE/HlMGZo1JWX4gPVXV77ghW3IrmGMTTBx
 j3Iai99iFWqgdr5DQX3dvVzwm0BnN2tUf1mkl8zzCfokBiFv+I/5c8jp8Ui08RjICh
 CshTkrdsUv0TMgkpph0/1QCYfwvTtBdjopsZnHsgEOWE1wuRR1rw8G/iMLmyY4huJD
 aWV9zGzA4vv2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D90C853E55;
 Tue, 15 Dec 2026 00:43:12 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 01:43:10 +0100
Subject: [PATCH v4 2/4] cmd: button: add live monitor subcommand
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-button-live-monitor-v4-2-c525e7dfac94@protonmail.com>
References: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
In-Reply-To: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, David Heidelberg <david@ixit.cz>, 
 Simon Glass <sjg@chromium.org>, Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797295391; l=3568;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=BXBKmYiSzlgXHw6HwuNDV0Y4RRDEb8HjrGwC44ynKqo=;
 b=snsNhwOLbWraPTQZ4oyZ0lFNHuj/n6vAkZV0/51LlG31GAeb9olKuwEbaQHOaKB2isJE2aOpl
 AkQNgYmB2SnDqoRs3sejs0ykuGA0SqjaNVCFGjcn8KO8eOqiyCaVZ1D
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 00:45:17 +0000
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Add a 'monitor' subcommand which redraws the state of all buttons
every 100ms until Ctrl-C is pressed or a timeout expires (default 5s,
0 for none). This allows the buttons to be checked live on a device.

It reuses show_button_status() so both subcommands produce the same
output.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 cmd/button.c | 78 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 76 insertions(+), 2 deletions(-)

diff --git a/cmd/button.c b/cmd/button.c
index da1bf1f6e3b..268f5a64952 100644
--- a/cmd/button.c
+++ b/cmd/button.c
@@ -7,8 +7,14 @@
 
 #include <command.h>
 #include <dm.h>
+#include <ansi.h>
 #include <button.h>
+#include <console.h>
+#include <stdio.h>
+#include <time.h>
+#include <vsprintf.h>
 #include <dm/uclass-internal.h>
+#include <linux/delay.h>
 
 static const char *const state_label[] = {
 	[BUTTON_OFF]	= "off",
@@ -65,6 +71,60 @@ static int list_buttons(void)
 	return 0;
 }
 
+static int monitor_buttons(unsigned long timeout_ms)
+{
+	ulong start = get_timer(0);
+	ulong elapsed;
+	int ret;
+
+	/* Probe once; buttons which fail to probe are shown as <inactive> */
+	ret = uclass_probe_all(UCLASS_BUTTON);
+
+	puts(ANSI_CLEAR_CONSOLE);
+	printf(ANSI_CURSOR_POSITION, 1, 1);
+	puts("Button monitor\n");
+	if (ret)
+		printf("Some buttons failed to probe (err=%d)", ret);
+	puts("\n");
+
+	for (;;) {
+		struct udevice *dev;
+
+		if (ctrlc())
+			break;
+
+		elapsed = get_timer(start);
+		if (timeout_ms && elapsed >= timeout_ms)
+			break;
+
+		printf(ANSI_CURSOR_POSITION, 3, 1);
+		if (timeout_ms)
+			printf("%lu.%lus left, Ctrl-C to quit"
+			       ANSI_CLEAR_LINE_TO_END "\n",
+			       (timeout_ms - elapsed) / 1000,
+			       ((timeout_ms - elapsed) % 1000) / 100);
+		else
+			puts("Ctrl-C to quit" ANSI_CLEAR_LINE_TO_END "\n");
+		puts("--------------------\n");
+
+		for (uclass_find_first_device(UCLASS_BUTTON, &dev);
+		     dev;
+		     uclass_find_next_device(&dev)) {
+			struct button_uc_plat *plat = dev_get_uclass_plat(dev);
+
+			if (!plat->label)
+				continue;
+			printf("%-15s ", plat->label);
+			show_button_status(dev);
+			puts(ANSI_CLEAR_LINE_TO_END "\n");
+		}
+
+		mdelay(100);
+	}
+
+	return 0;
+}
+
 int do_button(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
 	const char *button_label;
@@ -77,6 +137,17 @@ int do_button(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 	button_label = argv[1];
 	if (strncmp(button_label, "list", 4) == 0)
 		return list_buttons();
+	if (strcmp(button_label, "monitor") == 0) {
+		unsigned long timeout_ms = 5000;
+		char *endp;
+
+		if (argc >= 3) {
+			timeout_ms = dectoul(argv[2], &endp);
+			if (endp == argv[2] || *endp)
+				return CMD_RET_USAGE;
+		}
+		return monitor_buttons(timeout_ms);
+	}
 
 	ret = button_get_by_label(button_label, &dev);
 	if (ret) {
@@ -90,8 +161,11 @@ int do_button(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 }
 
 U_BOOT_CMD(
-	button, 2, 1, do_button,
+	button, 3, 1, do_button,
 	"manage buttons",
 	"<button_label> \tGet button state\n"
-	"button list\t\tShow a list of buttons"
+	"button list\t\tShow a list of buttons\n"
+	"button monitor [timeout_ms]\tLive table, updates every 100ms,\n"
+	"                             \tquits on timeout (default 5000ms,\n"
+	"                             \t0 = until Ctrl-C) or Ctrl-C"
 );

-- 
2.56.1


