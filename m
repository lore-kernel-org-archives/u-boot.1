Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7D8606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EAZIU9u2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULHhGTvo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0AFB440938;
	Mon,  7 Dec 2026 18:14:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R_tAWvqj1E9x; Mon,  7 Dec 2026 18:14:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 22CE1407D9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667294;
	b=pJhck0wunaRKoePZW5cEBo6ayV6F6DB9uK+KNQtywH4siDB7JjKXLwipCItPMSBoKhXv
	 +ofIK3mKhoJTLsI2s3iNksQX1GAAZ7mlWAZW0Of5qt5EBIE8jSR5FMMhx6b4ddFSO7nXo
	 WS1AsLUcfiAoPadZY4roLfg7FMDcDyNi+ZKNXcdhw/f97KducUOaEDsZfUwckZr341Ti2
	 +Eemhoi/CqYuddVbEgvTA7zRghSGEigTAOHhEwV4FteGVBUkgaD9t2BKKi0Wj18zFtK/A
	 8dHBWC4pLUoHe/Frpyc9UMo8wVb/eGvh3yT3tDtmnRdoVz0S4aPwloK3/ofPkY06b6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HtPGtHbVt2O2mppUAsJSiKziQt+0peDY+6eHsaQqdEg=;
	b=igmheQfY42PuUoFKk+kBmTpa8TpgLWJSrFISwGyirRPz0iay+oIkeXS9V2ALN3pE01lQ
	 CsmlXCgJNuYSsawk+LIk9LgqGcqjJ364RbJ2g7JncwKVff/Bohmo2cSWRnburIy2Fs25A
	 ZQzlPRFlcK3hVB1Hx6AbW9QBn0YlDwpEqItp/URmuwu2XuwJAtZL+d4oo09XJnAOQrBsQ
	 L+kRLgiVphRxwQJ4tDHSMN9eqlL1REAsVthRQVfVfueFwDGnz+OZ9HIjFY9rNyVOiY7lo
	 AwAzl0MtrscveB10gAseCSDyjjyglv6G78593xNYMHmHAta/mC4ApLiqb8KBi62VBLA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULHhGTvo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667294;
	bh=HtPGtHbVt2O2mppUAsJSiKziQt+0peDY+6eHsaQqdEg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EAZIU9u2fpR9rClbZBz0nwPO0g82f6ccSHbFlPV2lsDpEhrtbcmpFDIwp1X0F9t27
	 urFyf56HP5ufXF47uUSeESYICfqNvvOtRVKOidVOSn/vP0U1DTio7OOXFj7Qgjbw46
	 pKJBXkjwrbQ7cIJA4XCq+20bdUk3/U6EosUdo0a3lnLGavVwXcUNYbA04+uFBCf4/I
	 wVNN4uWz5TFvciiTMh6c9gA7IUMXsNO5zutFO1ipfDl7gqWbt4kZvFSlTbRKo/UQxe
	 L7mCmD0mSnLGamc8ip6iXQtJ2ZnRd8nc7VNdUhS/KbL1Qt5KpIeCAqcBUygNYRYKvk
	 akzJzjjXrgCEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 22CE1407D9;
	Mon,  7 Dec 2026 18:14:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 411AFB6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 279D7407EC
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id voOpX38YuvfX for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:14:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D106840741
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32e; helo=mail-ot1-x32e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ULHhGTvo
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [IPv6:2607:f8b0:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D106840741
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:45 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-843cf077f10so5282423a34.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 10:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667284; x=1797272084;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HtPGtHbVt2O2mppUAsJSiKziQt+0peDY+6eHsaQqdEg=;
 b=ULHhGTvoZXi9CnAo/UvnsXcvipttfF1kCnmz0K7HKhFvXB23bCKJ0DKOVRkucUWkjR
 U4vMl+OFCKc1IbUBBS8h0X427ljAEevGS8VuVjedl5dCAUcD3mtnn8EN0EF+sluBSae8
 6vacl6+HjCoFY59oIquHYwTx76u+L4/zlplIsd2TJBr0CZ9J+rG/nFd09dj5h/jycmBL
 98EzSCGfbxePTtdS4IG8UX41dc15MTV2r7jPg2fHgEwDkP/67ndePl5nLyTVFPH0RYVa
 3YGy4rNdsIhDiZsRkgOA3ldZsLNipwTeJW29dkgbJ/Cj7gL3knEyFm+d395CnkWGc3mQ
 nrRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667284; x=1797272084;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HtPGtHbVt2O2mppUAsJSiKziQt+0peDY+6eHsaQqdEg=;
 b=0PemdRyNGDflht/b+NuGsJzyqsJw2kcaStC3TQ5VqdAhG3/dftUH1EVFIQbwWr7zec
 Qjc714Bm6wTk722JGln7TTSWz6b7xtgQInnbNvqOlNWH6SsO1WiRN9nubvFAsDXMK7i+
 S6V2g3DDU3H3CMFZ6c3POGU7Dn1IwJ5oUlrqLdOE1DYmmBtpdxq574/2rvo63UsS53Es
 dL2gPY4QmwahZIjK+AEPTVly6+6llyReb96A+J97huW+mQf4O2YjPpFspkInzXt7l4qw
 BbOcCUeIveVgWf/RzL3eYPirAZlVPXGVpQA+faibiE+GEWPTTm8fAVMQVIf4+dxclrpb
 XLZw==
X-Gm-Message-State: APuU4Z/GoUNP21fOWb0VaK+CjtTceLF8cEo99iuz9cWoRh69jc+rN+dg
 pYXUccOlVJDeRYE0IMJiZyyj3eSWKNuFEvXi8lSIjsnU2av6QQfR8Dgq
X-Gm-Gg: AZFdTZchaz9hgOVJQZylbLA0CunNx9TKdJ+vsAvLIDQL4VIxe7NBomKJVMYmVMyedCO
 WakJZ1LxxljSYuPyCq1BM7AXkSFI3IuJLBQCu/BCz+V24F4PkXh6zhHragdG6gljMHCz+kbDIvR
 x0GuQGmGEsA3Xl0Q8LHrwmQS3Djbi8wStKDEHKyxX/3/mI/ADrZV3oEPB350BHBHUIFCW2WgHmD
 cD5igZwxLVhDHSCrBNEhbnlYw335EGRhNPH3SC/aMc1DIepRp1p2Zgo0Eusrn/r/Ph+7e2S5TzY
 WwcdoGdD/VmEi8wY4FLXrypvWEuRWPynYR9zXZ1nped7hnqIJHSfcP5eQatbOqQawltB85mhXn0
 +daQ4AExBT57RltvSe8aCMgye3jb2JtfeKEosC4xClPkcTuJL/ndu0CVipeA87FKkV9JnQHul42
 +DjLjW5tuF0tfPCFPkqMv094hPImxPP5z5Ye4/SXhFElIPwqAyKELGWEyvkvbGzRfm9UB9cE4Hv
 nMic/PTeQO4wb0U5krUvxwTR95MbD9wjvAcfNDT/P4J2QoQ1vR5f4WQH4XnYpHM58guJ7PLgv5w
 JAzcD71VCSlqfiMt/sAlKeE/uh7TLWu+xnRUALi9Dv5vrQy3bGKYmUTI0eHWfBMGhjIkzEPypNL
 lAaZ821QEVozO7V9HBDtpOqu0smPV1HwDrLUIF7dvm7/sbvj03Zk2BzA+KvSBl82zk02E5ILYtn
 lXEhVoCb7Vp8RMI+2CQsBdtkLnPJVlGh1Dt44MpKEWCggO/LRDaXvnk9E=
X-Received: by 2002:a05:6830:2e11:b0:862:b4c2:d173 with SMTP id
 46e09a7af769-863f8a1762cmr12048744a34.31.1796667284272; 
 Mon, 07 Dec 2026 10:14:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm11798774a34.2.2026.12.07.10.14.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:14:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 11:14:11 -0700
Subject: [PATCH v4 05/11] net: fastboot: negotiate the UDP packet size on Init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-lwip-fastboot-v1-v4-5-32df5fe57584@gmail.com>
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
In-Reply-To: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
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

