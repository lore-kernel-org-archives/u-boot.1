Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043F0606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zlN344tc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISWouLEb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D579B40CF9;
	Sat, 12 Dec 2026 07:02:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fv0cdtVBBNKm; Sat, 12 Dec 2026 07:02:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F88D40CCC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058979;
	b=KZp9FByV09JH1qs2OhbRv2erwbAiDOYOMavI5xCdBFcHkdUDKY/0+oo5ScxxFlG81lUC
	 gGaOL7h+VGrw3NqJ/qVr9GxPHZoGyO7846bzETQlzdgsDl6ja7j15/6sszTKzaGiB0hgi
	 6Q1Wd2VozGqqsYtG6oaKXDkpSKdYcG4VLOpTqnP8u44/2ltI2G3z0jJvqzW49gZExx9fb
	 esSfovKHOWpUMIFL5PX1kcf3o/imAJ8c3HUugsECzzRY0d0U2/LV5k2iPRZ3Ors6cTnJI
	 V7SlYvfp6MEmGMUYU0WgOBXYt7Z7PMAFZ+YDYDL6lWRjSu//VF9XKUwzuQ4i5YIJlZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058979;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=EU4uCRsBnlc9XnW8XtWPa7d2KG5vz8pJh9WS3g2pxNQ=;
	b=FsCisgv0TFst4ejv8YardU786Wbiv74vcYdIPK2AJqdcbBGZy9ru2Tpw6bo6Dt+Z+7Kw
	 DA5jpLXfUwBX1m88lF2zSwBCm1QSKmGZZf8Uah7kvdR7mb8VDQek+rQ4Mr6ROKDJ/IiIP
	 /2F5t3YnZg7kbG42xRSSNq3inotZGV9fQlj+GzxsI7U9bm9c3rMxwqE9yyCz4wgR+Rm5H
	 4RDujzZbPRQPKQ9O0UYCzYbkMA8TDGMUznhpxJBXBRYKbE/yYPqTUokqGnonPBufAkwUi
	 I0xdUTXwHUxTHjg+NnIYJLAMGgnaM9R34KmHu1xJOX3XyUKgiRTsIP7jneVEThiKCjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058979;
	bh=EU4uCRsBnlc9XnW8XtWPa7d2KG5vz8pJh9WS3g2pxNQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=zlN344tc9IPjP72FDV/G93LJSFSnDZr1QZqJadsV6i2ACoFF0T4uP+vp6xlp1nraV
	 pN+EIzoLbH29kBiO1NjqlkrEhzVi+O1d9DKXm77pMaq3J0lE6cF+9sMd64utW4ak4A
	 t1qJqPG/oiU8kvkfUmhGTBUeUH77Mmz0OAxs2pFnpzt92rZ+bYo90YRpgCO/X5IPJo
	 rG8pLqWLCpD4+i/5StwOyNmo2sij5JOTGRp49edksv+C1wuMbya2dtuSCJGRJ3gH0c
	 r3ueVwMUdSuWPd24paLPE4/RowqAR/hlm3Oh2Uv78wwyqh2ORJ9M704jo8geWH4x4x
	 MlZViH6YQYw3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F88D40CCC;
	Sat, 12 Dec 2026 07:02:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 384731BF
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 332E381E77
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NbBHAqs0TGdh for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7CDC581E93
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ISWouLEb
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7CDC581E93
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5D0CF612C2;
 Sat, 12 Dec 2026 03:35:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7CB571F01562;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046513;
 bh=EU4uCRsBnlc9XnW8XtWPa7d2KG5vz8pJh9WS3g2pxNQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ISWouLEbWhrRnU+dzzbLakDTGAD5PLtlkrrHa0eY1dk4Y0TI1mwwcagYpGYx4XGv3
 jDJefVc885cel4PZCs8NUAiU5UELuB6YNLO0Ybjd+9EpWIDh5whuU5dCi3fqrR5kmj
 ZynLxh2tU8pdBjjtAfx9GebssQldyyQQuckc3AajIU/LzBdI6tLO6knrD37Zn3kDnK
 1OxZ0TrrGa+TBSRpHY00Vy6nKZtw70yPUTam9ykRXbaRW8kP15DeuFNmBPaQmTEKYl
 ucoLaZlXDqnfF4Iqjo1S9G2Ahf3Q6C0ehZM3jsUMEhTOajKUkpSgJ0gHForxZeg8AB
 5WMECNlnzPysQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 03CB852C43;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 19:35:13 -0800
Subject: [PATCH 07/10] input: button_kbd: Debounce button events
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ppp-v1-7-5752d3cc0ed1@gmail.com>
References: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
In-Reply-To: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Marek Vasut <marex@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=2680;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=9xvt3inqK/J3tuHe1Kd8/Xy8M33ab/6uGnx1HGMzVS4=;
 b=EYYScdj6K8eq3CPehc6NmjyvKOAfXoFBeoCXN9fiRl75jIPhsktrzScZYko6s52uOV6Uu4mgA
 h/iwq0AJftQDkmy9Zjxhn6ECmncLmvBb4QjJxdnl8BxWkBe4+3q96SS
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: guptarud@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rudraksha Gupta <guptarud@gmail.com>

button_kbd reads each button once per poll and reports every change.
Switch bounce and the slow voltage ramp of adc-keys buttons therefore
turn one press into several key events: in bootmenu, one press moves
the cursor by several entries.

Scan the buttons at most every 20 ms and only report a new state once
two scans in a row agree.

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 drivers/input/button_kbd.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/input/button_kbd.c b/drivers/input/button_kbd.c
index 0a917ac8b99..498dcd41472 100644
--- a/drivers/input/button_kbd.c
+++ b/drivers/input/button_kbd.c
@@ -11,22 +11,30 @@
 #include <button.h>
 #include <dm/device-internal.h>
 #include <log.h>
+#include <time.h>
 #include <asm/io.h>
 #include <asm/gpio.h>
 #include <linux/delay.h>
 #include <linux/input.h>
 
+/* Longer than typical switch bounce, so it settles between two scans */
+#define BUTTON_SCAN_INTERVAL_MS	20
+
 /**
  * struct button_kbd_priv - driver private data
  *
  * @input: input configuration
  * @button_size: number of buttons found
  * @old_state: a pointer to old button states array. Used to determine button state change.
+ * @last_state: button states seen by the previous scan, used for debouncing
+ * @last_scan: time of the previous scan, in milliseconds
  */
 struct button_kbd_priv {
 	struct input_config *input;
 	u32 button_size;
 	u32 *old_state;
+	u32 *last_state;
+	ulong last_scan;
 };
 
 static int button_kbd_start(struct udevice *dev)
@@ -63,6 +71,7 @@ static int button_kbd_start(struct udevice *dev)
 
 	priv->button_size = i;
 	priv->old_state = calloc(i, sizeof(int));
+	priv->last_state = calloc(i, sizeof(int));
 
 	return 0;
 }
@@ -75,6 +84,10 @@ int button_read_keys(struct input_config *input)
 	int i = 0;
 	u32 code, state, state_changed = 0;
 
+	if (get_timer(priv->last_scan) < BUTTON_SCAN_INTERVAL_MS)
+		return 0;
+	priv->last_scan = get_timer(0);
+
 	uclass_id_foreach_dev(UCLASS_BUTTON, button_gpio_devp, uc) {
 		struct button_uc_plat *uc_plat = dev_get_uclass_plat(button_gpio_devp);
 		/* Ignore the top-level button node */
@@ -85,7 +98,10 @@ int button_read_keys(struct input_config *input)
 			continue;
 
 		state = button_get_state(button_gpio_devp);
-		state_changed = state != priv->old_state[i];
+		/* Only accept a new state once two consecutive scans agree */
+		state_changed = state == priv->last_state[i] &&
+				state != priv->old_state[i];
+		priv->last_state[i] = state;
 
 		if (state_changed) {
 			debug("%s: %d\n", uc_plat->label, code);

-- 
2.56.1


