Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47DF606A323
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Gbi/IZwq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gz6rb3DM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C101F80DA6;
	Sun, 29 Nov 2026 06:55:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MPbklMY0wlQA; Sun, 29 Nov 2026 06:55:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F2AEB80D59
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935300;
	b=HpyUufBl7p2yydp+qUqyQZJIwhP2Enyjt1FOizrTs4NC73DCaB2lle/KHQiwit/d6/lp
	 HAlubqldvJg9u+MiYqEiBGQTjJs4pMtoY3UWyxsu0AqtZ0OiMPFlNYLg6n7babdgz2kXr
	 NWeaRC3Xs2aD1CUmdmsM9yip7YoPxmj2BuwF7K4NszfJ4iTbdkLG9wsNKwqvKHSoEFhpl
	 0bljAGNgmaCtQENEUhWS3bcCgp1kvoG26/lgyULgrZZ1gMH3JeRsx26nlWU7gDRsUDtYv
	 Yz4JM2r7NVwdYK17t6haa7Ym86TYwlCQ2ex2xXftdG+WN0KRm47de9er/lK7dPFbX3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Krj/OgQnAfNl1iW0lPzvTlkbWuq3NZXx2KHsBpymhY4=;
	b=VVIPynNaVZcWJYk5nVAeT4EeonDYEg8qC0f1o+NkhOGKGDWj7CXLIVgU2JIzylVSBG7s
	 pQuTYqR7w9GoI6VImzcu33MAuWy+xfKC1DuEZiMymApDa2sXeCPMz5rfHRprYVYUJtXsS
	 r22f1WXggy/q4udHTjowvtWokInFPlz+uhLIAJsFeXiCqTZYIcd8wHUZ/9HbTh3cDXZOz
	 FImgAuQMNHk2ZZN6yYt8Uhvim1mWeZPrGo7RjxgEwVjIXFP9X/FmSDRtRS/SutZdUMj58
	 UMATyXySg5OjZNBj8RxWTDznjyaQp1600P/iYdw8AWMzEmhW8x7UN8VSYKbzwD2FFsA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935300;
	bh=Krj/OgQnAfNl1iW0lPzvTlkbWuq3NZXx2KHsBpymhY4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gbi/IZwqUaCMXkiEPZSdS1kEGtfLuFj3duU+V1Z/rrITCzNkqkjHZyeE4nUPw4ZQh
	 aroPnsLFAaB83rLUxFZ1KyktbNLDB3acZ/FgZWQEn+Vh4fbZPgclq5h+F3oi7Vixc8
	 XWVve+3gY46rFilpwbdhcBOyUD2nqU3pqTGpuf6r3GnkY3yxsFca0QwWzLZrY+Pj9k
	 x2YfrCA5CDxr9ixCYU/Yw34O7w+38y0X+q/+DLOCaMtjZUJOWUUkcSJsK+pTpAZWiy
	 bHq4ozuIsQKpfABRl6aTfQ6iW7486pPtJRHUekFymJrcDes6KYti+mLBTOakOmw4G0
	 nkYl+WuJJQK+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2AEB80D59;
	Sun, 29 Nov 2026 06:54:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EA47A0B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 55011400BD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sZXr-YGUIHnH for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 751654005B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::236"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::236; helo=mail-oi1-x236.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gz6rb3DM
Received: from mail-oi1-x236.google.com (mail-oi1-x236.google.com
 [IPv6:2607:f8b0:4864:20::236])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 751654005B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:50 +0000 (UTC)
Received: by mail-oi1-x236.google.com with SMTP id
 5614622812f47-4b28d7c729fso7195608b6e.0
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935289; x=1796540089;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Krj/OgQnAfNl1iW0lPzvTlkbWuq3NZXx2KHsBpymhY4=;
 b=gz6rb3DMXEJhRe6zvOtZOWooda1m3CdQb3pMzymTFyvFWYgiw+A+QWIj0tvgRBauZu
 +/exXBe1zzppBXxmEmc43KnvvJQkQU9tYmMq8IvGemIc1s2TaqCUkncSQCk5mYqbyzGZ
 iY1yrQaAZ+6KHoJ/o+HYDBv2qqHyteRXPPX86cBkQMUyLGMqgqJeO42ydOPRJOGXfqzd
 6vPWrsNrNjAUcDoxwSZ9nBV1hiosA6yphnSjEJMHZKtmVOUyROjLTV63tiFLNCBZ1Mk/
 C0LCi6G72JDwJfoHUxONI2fnhuZHIrEn9X0+1kGmacd0TuR1QVb1m43mN431ladv9Ayt
 geyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935289; x=1796540089;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Krj/OgQnAfNl1iW0lPzvTlkbWuq3NZXx2KHsBpymhY4=;
 b=CcUKY/zRT3QIBhzcG5lj+qjqn3CebcD5MXBllARVglRFDmXWAR03Mikg+yYl2dl0UL
 SCYlztpqiA8GgkjZnd+syf6MBpeDIY7pG8pL3e/OAcn/UcHMpSJgCME1FYqlgfh7LXZW
 rYMt+Ub9dUaQgQu7Tqw6CKoJofsQHYiVKESwkkybucgUcVcgeQWrLj4r4H2bjY31dHup
 iAzL2LFFG+2BlOFF63DJmIuJwjvJ4xJ5evosZCY/Fl/jf/yiUCdQ4SeXlQy2baIalDyl
 MelAoDdtCyGR5I+lCOVFATaLPFaW4R1sX5oYpKkrG0NqILAcwTjKdThdWfAL4i+eN9WO
 /pmQ==
X-Gm-Message-State: APuU4Z9t9J+XVawV9KVevik/34dhS9hgEceXw+pIERRoDjh4Ldzcb/4b
 SfrpcNUxCXeA9C6tM4sDFVHsxYVu793kbK1HV0iRW2LEtNKH/z0x+JR2
X-Gm-Gg: AZFdTZcw+mt0yGAP/DNsLRjjmt/REkMAptnEtUpd5uM+bGgQwjl8Yg9GABUZH2NniNt
 98CzcFvYBAR5MAe70rckz84OU5Or+IP6g2qeIfsEGFvRla9Ay/CLwUifOm0gIzVPlgOGx/q5LcR
 baJxWHa3DP3HacDlSF9cHNi2CYWRKOZP17QALsuiKMXmbghLNZU70Tr16F8Hj1o6YiFK1IfyEl3
 fkBVyzZEmq3VbI9D8aiT3d6qzq0ycUIvPlmYVlz4I9dtl6vvrU41GGwKYS7DjJRPYwRA2tOy9FQ
 TO7iIqIs6F3XUA5ZZ0uXgTcymT1Tkm92MpIqYOA0YIo60H/i2i7zJW9XmciGkbRN0HVuob6IQL6
 0O6Zp2OXEGqh0Z/WtcfiR8nUOTMrvNhDzifb0iepvLEPcLWCVIayu9EGiNzzvb0tnMXnLtJokH3
 yOSsruymp7Brdg1wItbMch62i18YdE03zcHlvf1yYNIVZXQzp3v6H9NNmlGKbnIj+Si78WNjuxR
 WXNqQkvWtbljAa6YQdQ3luaTrLCfBxFI++M6jKWPGvVh7GGIK2+zEUrgwCvrzYzMybuaF6DHHIW
 TSDz58p1sJQtrJyxfexiUHHIoe590YKFcoSEAs7JfbW9VrEak4SEjkrDg2q4H9hsdZ1VIpkDKK5
 p+0G3k4EacDJ88CUSP4wRixHtnc599TxlB/QDFAHvvF/t774Qu2/HNxOKEkWQob7SOUsaGkzQi0
 MJcYCTwspsQkxjvn1/BhUCjBFyT4Xm2/Jh/sUg7nXH9lWHD415sT87NT8=
X-Received: by 2002:a05:6808:1992:b0:573:fc:19af with SMTP id
 5614622812f47-57a089106d2mr32030669b6e.14.1795935289102; 
 Sat, 28 Nov 2026 22:54:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 23:54:36 -0700
Subject: [PATCH v2 05/11] net: fastboot: negotiate the UDP packet size on Init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-5-2cac7858b38f@gmail.com>
References: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
In-Reply-To: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
To: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 Simon Glass <sjg@chromium.org>, Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A host can advertise a smaller packet size than the server or reconnect
after abandoning a download. Validate the Init parameters before
accepting data, report the negotiated limit, and reset command state
only for a new sequenced Init. A retransmission gets the cached response.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 net/fastboot-udp-common.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/net/fastboot-udp-common.c b/net/fastboot-udp-common.c
index a45551700de..69a35b5f33c 100644
--- a/net/fastboot-udp-common.c
+++ b/net/fastboot-udp-common.c
@@ -6,6 +6,7 @@
 #include <command.h>
 #include <fastboot.h>
 #include <net.h>
+#include <asm/unaligned.h>
 #include <net/fastboot_udp.h>
 #include <linux/printk.h>
 
@@ -27,8 +28,12 @@ struct __packed fastboot_header {
 
 /* Sequence number sent for every packet */
 static unsigned short sequence_number = 1;
-static const unsigned short packet_size = PACKET_SIZE;
+static unsigned short packet_size;
 static const unsigned short udp_version = 1;
+static bool initialized;
+static char command[FASTBOOT_COMMAND_LEN];
+static int cmd = -1;
+static bool pending_command;
 
 static uchar tx_packet[PACKET_SIZE];
 
@@ -112,9 +117,6 @@ static void fastboot_send(struct fastboot_header header, char *fastboot_data,
 	const char *error_msg = "An error occurred.";
 	short tmp;
 	struct fastboot_header response_header = header;
-	static char command[FASTBOOT_COMMAND_LEN];
-	static int cmd = -1;
-	static bool pending_command;
 	char response[FASTBOOT_RESPONSE_LEN] = {0};
 
 	/*
@@ -141,6 +143,12 @@ static void fastboot_send(struct fastboot_header header, char *fastboot_data,
 		packet += sizeof(tmp);
 		break;
 	case FASTBOOT_INIT:
+		if (cmd == FASTBOOT_COMMAND_DOWNLOAD)
+			fastboot_data_reset();
+		cmd = -1;
+		pending_command = false;
+		packet_size = min_t(u16, PACKET_SIZE, get_unaligned_be16(fastboot_data + 2));
+		initialized = true;
 		tmp = htons(udp_version);
 		memcpy(packet, &tmp, sizeof(tmp));
 		packet += sizeof(tmp);
@@ -238,6 +246,11 @@ void fastboot_udp_input(uchar *packet, unsigned int len)
 	header.seq = ntohs(header.seq);
 	packet += sizeof(header);
 	len -= sizeof(header);
+	if (header.id == FASTBOOT_INIT &&
+	    (len != 4 || !get_unaligned_be16(packet) || get_unaligned_be16(packet + 2) < 512))
+		return;
+	if (header.id == FASTBOOT_FASTBOOT && (!initialized || len + sizeof(header) > packet_size))
+		return;
 
 	switch (header.id) {
 	case FASTBOOT_QUERY:
@@ -252,7 +265,8 @@ void fastboot_udp_input(uchar *packet, unsigned int len)
 			fastboot_send(header, fastboot_data,
 				      fastboot_data_len, 0);
 			sequence_number++;
-		} else if (header.seq == sequence_number - 1) {
+		} else if (last_packet_len && header.seq == (u16)(sequence_number - 1) &&
+			   header.id == last_packet[0]) {
 			/* Retransmit last sent packet */
 			fastboot_send(header, fastboot_data,
 				      fastboot_data_len, 1);
@@ -268,6 +282,11 @@ void fastboot_udp_input(uchar *packet, unsigned int len)
 
 void fastboot_udp_init(void)
 {
+	sequence_number = 1;
+	last_packet_len = 0;
+	initialized = false;
+	pending_command = false;
+	cmd = -1;
 	if (IS_ENABLED(CONFIG_FASTBOOT_FLASH))
 		fastboot_set_progress_callback(fastboot_timed_send_info);
 }

-- 
2.53.0

