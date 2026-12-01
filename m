Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB017606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UtDwl75r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j31guEpW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 148E581EB7;
	Tue,  1 Dec 2026 21:33:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rML_1rI3tpxK; Tue,  1 Dec 2026 21:33:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6C3AB81EB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160812;
	b=TrdsxC59ZpuHygrkjSiqYWmYwOG1FNs7pBg78YiX3netngCHxf4WeUDq7kP/bJA6i2GW
	 gzmpjkM0sT7eyLtvgRpxme5WQxuALA8QHMNszgN6ztU3Q6IKEY37p64eI2/1SUZFQ9/ay
	 igNbd2pFSjXSToOCFsW2EjTynhp/C5ejie0j9kVGyHyvk5uQvA2BBTyrtpUtldskGBizo
	 JhEJ6CSX7oU9viKvFnN1BFavUTH+x2fgfrNa882RYkXu4MPMrvopIfj4aK4DvbjW5L5Dg
	 WVSF8uuCajP3higrU/xBPf99oCUQ8mox7rLir4UenIBQtFRbMfvulfIUMQOVgx2Fwog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160812;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=7k9OM2noFmkl1Kiin6JN/M0dg1/Y4pyGyfhRKMbH9E8=;
	b=W+6Yqhr5o2vo4Z/+OJtYcuHAjE5KlDBs+zGSksyjNRN8/Bwdz+bgIvSYuK4D5ya0LIov
	 gJB71hfEwFJPvyx1hpLQbpWo3ksAxm38Yn55rSDjzkHsVqgn6Lepn1PN7PuquCMg4eER+
	 dwwG1ODGtcAJ+c9LD4TVbrsxkRZ8widzIoKc5xWL6LxxX2x3OHMKJjk5iBifE6MECSlB5
	 HPGV2Xug1VmFLFPbUYPu0BBAuvTLnJCFoLXA5Ofu7g1QAwyJftph5kMls9AAN8TEJVbyU
	 J0TbW+FWGeqXYmlUWFdbyVoLAmQuu+KccsekPc8MmDTWONP9TkSRVSHF+WPIqfJKiVg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160812;
	bh=7k9OM2noFmkl1Kiin6JN/M0dg1/Y4pyGyfhRKMbH9E8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UtDwl75rIUZhoSai+i5S70RqzF7U1A6+duV4vix03IgaPSr6mK9k1uafcIMoN4R7/
	 k3YxBqWT/zE0PFX7mgzW1JPOZhhV0DcQ1WQ1A7huyTzJj1CA75RVPAo5mNLdD56PIA
	 /y8VzEz+VqJ0BE6UPD4KkzYmxDCmGpxXTH2Jf/m8fEBpAcK1jLDTmLWT7Qv2EdEAJS
	 tG17R0R5hOvBRamv8thHY0Q/r9gzq/EfQRkt3fsFvMTKiWImYfy/kxPpZwlDtKnj+l
	 TxfDFdCmlk7yc0c8yg5TXTQKsv1ej8SLrRcXuEZyPhlOx9QHdWCxuV7+xzEPe+jKDk
	 Yo8d7vYIhUMjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C3AB81EB0;
	Tue,  1 Dec 2026 21:33:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 28649AFC
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0E6CC4016B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UVPc44AX-_qT for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4A2C04008A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=j31guEpW
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4A2C04008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:24 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-71bb0f27587so1965851eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160804; x=1796765604;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7k9OM2noFmkl1Kiin6JN/M0dg1/Y4pyGyfhRKMbH9E8=;
 b=j31guEpW2vNA9zlwU1ob9INu4ZCYi+T+hvF28tCNYS/L2X9/77s7XBitzJYjREQ851
 0/FZL8GWHF87aFOAi4eRIfrDqNIm6bXDgwTBMBz0LKEA2jrnFuBBJGzgaB/M26wN/KZH
 FKSkOqMwme+QBgZYWLVoiStaDTsWTHF2/Spdv+uhzbm6RRVcZ6z7DmwDwyBAqsfa4KbS
 NlyKaLPhSJuhbrSK7LyCOjwPgsfIDoviBZ6bisJHDdh3WTrPKtE7EjrvyudcjCghxTcQ
 EVK98jv/Psl6gv+2UpP2kyey4v7T3biwj3xS6WzIw98ZcRsMlVIOrZKMLbHwilvQl7rb
 PdDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160804; x=1796765604;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7k9OM2noFmkl1Kiin6JN/M0dg1/Y4pyGyfhRKMbH9E8=;
 b=Gn0qOqXP4/THAsl9P7THLbQ3PNKiQx6SkOGmFfnKGdwncfUpFThd6np98ODLQ1ioH4
 dSfu3SrHWyh6uCW4raINvYibOS0epC/jWomFVV54HK8Z4YM6vAEo7a5IGB3cumXdUZJm
 iT/yYNaIw5yDqDYqJpJWpy4wp24oGpzr57qY1OjMLy0RLT8MSLCIArMycljxXPHhLMvn
 2cKLLriPF1lyQO4m3WDupP21lngEf8U4xtsm5cM5BIMsw5EbSH+SeP42xF9dNTcbDcqM
 MMmB4gz0/ir6hOFvv2k3AvNmKQ2Kq2kAjtSJxv0fU95D75Re/4w/u0QLeqzpIlIvQ91t
 COsg==
X-Gm-Message-State: APuU4Z9wFjyP9qIboj0iAjMfHUuS+PZYuBp+q3Jo52uy+6T5QwB/arnB
 wA5a+zPxrF/7jPn1DtC/X3oIl+JlW94WouaWgn5nyEb7YCFbhx0MHVpo
X-Gm-Gg: AZFdTZfxnsi4Zirs46qoiI1s9okrK2nduSMoIwF8PJv04Lhh+LoAAVI/mTlc0lPgJ43
 sHTFhd7k70jAq0eBJ0t1QjalqLeksl1gYqmf+ZNBRVByZMDUL1ttFb/kDAH6vxLc4u/Pj5QvNWU
 MsiazQ1vD/uKnlohUd92io6pXQn9djCCVRrpwvntlic3HlV7dYeUs89b0T/toTV4UL/Sh4qk0eb
 zTJvzONqwwgbu8n5ASRFvUVGv1ht0ajESuT+fzKXIO3AoZs94YRQrScefQ8gj6ImzmVNoSbrbhD
 gecGzkzUIrkN2IVRCCCLSA6i29LT5yH6LRTlNwlLPW9KOYo4306xGwJdYDrEdF+qIl9geKw97Gz
 XqU4RRfGgDZJU+kODaIjMP+7m6M3UxENas9+9FwqH/dtFyrszroVhOJnyTy/LFJRdZiuO5j+MJg
 5O/YZWLSqSYdfh49MFeT61oexGy+2O+Ti/vceXkkfe31StbsByxXm2MfKmQasIHAdFVthq6RZpD
 K4dZRZHYa3beVA5VW/uUDL/mRAZT8cqcQWLskAF87+NDcVKOh0L/FgioQASa4BFmQ3BL+tM7hco
 cj3LFUsGXsqOPo5h8/WYS4xdWCyuopplMLuSQaT8CCqdzM4htBMaMvIeCzAnDDc6794csE67QCv
 +n6mvHBTq/2e+ePe/FBZQBSxXdKX5Lw1mAfj5Y9mr0J2F6sgW6jSh9mzFFbZ04tJkAP54mSA8Hf
 osrVKuhR1yihRDfAlXd/lwW/0iNy/kHrXTbx//Yj+wfVXPQJayMG3Lkw==
X-Received: by 2002:a05:6820:248c:b0:6f7:c0ec:1a66 with SMTP id
 006d021491bc7-71b39437aebmr26089250eaf.29.1796160804031; 
 Tue, 01 Dec 2026 13:33:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:32:46 -0700
Subject: [PATCH v3 05/11] net: fastboot: negotiate the UDP packet size on Init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-5-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A host can advertise a smaller packet size than the server or reconnect
after abandoning a download. Validate the Init parameters before
accepting data, report the negotiated limit, and reset command state
only for a new sequenced Init. A retransmission gets the cached response.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 net/fastboot-udp-common.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/net/fastboot-udp-common.c b/net/fastboot-udp-common.c
index a45551700de..bd8cf5ca4bd 100644
--- a/net/fastboot-udp-common.c
+++ b/net/fastboot-udp-common.c
@@ -5,7 +5,9 @@
 
 #include <command.h>
 #include <fastboot.h>
+#include <fastboot-internal.h>
 #include <net.h>
+#include <asm/unaligned.h>
 #include <net/fastboot_udp.h>
 #include <linux/printk.h>
 
@@ -27,8 +29,12 @@ struct __packed fastboot_header {
 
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
 
@@ -112,9 +118,6 @@ static void fastboot_send(struct fastboot_header header, char *fastboot_data,
 	const char *error_msg = "An error occurred.";
 	short tmp;
 	struct fastboot_header response_header = header;
-	static char command[FASTBOOT_COMMAND_LEN];
-	static int cmd = -1;
-	static bool pending_command;
 	char response[FASTBOOT_RESPONSE_LEN] = {0};
 
 	/*
@@ -141,6 +144,12 @@ static void fastboot_send(struct fastboot_header header, char *fastboot_data,
 		packet += sizeof(tmp);
 		break;
 	case FASTBOOT_INIT:
+		if (cmd == FASTBOOT_COMMAND_DOWNLOAD)
+			fastboot_download_reset();
+		cmd = -1;
+		pending_command = false;
+		packet_size = min_t(u16, PACKET_SIZE, get_unaligned_be16(fastboot_data + 2));
+		initialized = true;
 		tmp = htons(udp_version);
 		memcpy(packet, &tmp, sizeof(tmp));
 		packet += sizeof(tmp);
@@ -238,6 +247,11 @@ void fastboot_udp_input(uchar *packet, unsigned int len)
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
@@ -252,7 +266,8 @@ void fastboot_udp_input(uchar *packet, unsigned int len)
 			fastboot_send(header, fastboot_data,
 				      fastboot_data_len, 0);
 			sequence_number++;
-		} else if (header.seq == sequence_number - 1) {
+		} else if (last_packet_len && header.seq == (u16)(sequence_number - 1) &&
+			   header.id == last_packet[0]) {
 			/* Retransmit last sent packet */
 			fastboot_send(header, fastboot_data,
 				      fastboot_data_len, 1);
@@ -268,6 +283,11 @@ void fastboot_udp_input(uchar *packet, unsigned int len)
 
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

