Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0F9606A323
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I/cfjrGh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdKxwkfN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F402580DA7;
	Sun, 29 Nov 2026 06:54:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dvp13m6pHSjy; Sun, 29 Nov 2026 06:54:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA77A80D49
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935295;
	b=FbFxeAqHM3gznC0ggKYq7D2zReeORjpE9EEpB/ewUs3pQuEFz7n3Il9F0ur/72IGYuWa
	 7wBi1YU+ivZHh/AsLsTds/6XHti7kzF+azDVBGbSeLwlaLoFxWMENdeI5PsecRJog2HEt
	 Osb/ECO4TE27a61HC5ZSyQduus78kNcbZ2QJcXrFRgXqVniEImDtj09ztVpFTqbT2AIXG
	 +w02vsQvpH9/+C1pOg6emme3sW6u+S1/amThWCIqJr3mxRDCXTlBhofIBHoWAj7ecMYaM
	 YaN9UL0xmU0IsoaWLkA/S1d5QbhKSoTb9vkJ6IPR0WSd7vL9hZuA2nEyL7Q7uqMJ6jQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935295;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=L/ghJAMbE/f4WIuB1TP2PMt6WQh/xj68xg1kWIdKwzM=;
	b=sgF06UbCBYVqfM8SIj+KRpF4ZXzxnrYUCY92OkIMFbNNH5CwHO4NSMnmVrAUZ37UPQ/Q
	 yG8QDaFeKD0nYyvb9ygWawgPX2B+ay64WsiWOypcMc1q9+1cw2JEYdeROlVgeCPRD9Nyt
	 cMuscsE6kwg+OeeftDQzhrqgIs51yh+Vdyktja9r05/bEs6aXqa3JzQB2HBlGRoOUKpJH
	 0rF6lChcC1nf5EHZCFZhGv4qVFauXsUEKt/680uxQAi2N6324C4+2Xyc/mAjPhemndKxK
	 ttl+oxJgHqFJOe6JDQ/UwQhxOPM5Q7YRoNkrDGIFMtBLbcnpCx0k+NKA3Am13JWIJNg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935295;
	bh=L/ghJAMbE/f4WIuB1TP2PMt6WQh/xj68xg1kWIdKwzM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I/cfjrGhgBOW5FXKlcMCHXy6ovG2BI6OcNMjUJO1M1tBYZkIf8Y5mFtaj25Rn/8Ar
	 YRatNB2Q3fr89DI8iJ+bt330IGTr+VNAG9eHsqwpDwCSc9QTWswdoUdRbAjjsDoOC6
	 Yo8rquaTdUxvI8BV3SmH7P188JrZV4vIt6H1b2Qi81Ktod2QbKVmt/tY1LlGmHaFIi
	 jEIL0gO1LiZiSvu8KOkeOFAMjg6HlyC5BEN8IJTItgL3plrBwdzqIZ2+Hi8zo3L8OY
	 n2Y5F1bY3vRhQYQItczY9eT7oPFOD3CtHOd10URM8u4isIwZQAySq3UU2SGo+qPPiZ
	 Tz1l4NGBrP3wQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA77A80D49;
	Sun, 29 Nov 2026 06:54:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E66929C7
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E419540513
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8-b9IyQ3TJhK for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:54:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 28487405F3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=mdKxwkfN
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 28487405F3
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:46 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-8631e07b756so5297534a34.3
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935286; x=1796540086;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L/ghJAMbE/f4WIuB1TP2PMt6WQh/xj68xg1kWIdKwzM=;
 b=mdKxwkfNtrtU4/jXz1kXbOpWmEWa3Sdf1mp2qGgpAhvme1g3vhLk1tZffReqqJpIEW
 ND6qIa8BvHoVDfdXx35swMoGWNgQKOmMyA4yFGjhHc6X8LJOCMydNY821HfeZoEpjwCh
 Ok+Ciqz1pC0AMq0vlqOwhqRv+3fURld+HwWyGKUIQNDtEIsqI+l978wg6JG/bVINrfQK
 GYVJuF8pBBJJUgQqY97M0Z6NI5zlluIxsVwcPHB/y/Z7w516MoHDdfysY2tRYCdvVIL3
 gFiEOe1aoTFFMkBmrN6hhDdR81vlXF9eKfxpiSixjJF1VOqAgDJgT6FMwwsV4cgsJMPn
 3a1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935286; x=1796540086;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L/ghJAMbE/f4WIuB1TP2PMt6WQh/xj68xg1kWIdKwzM=;
 b=m0AxDwugJuE5E4/WpUmhYsbtx0o8OZriovpoHCl4fkPNHcvsiMxJnT5BO1m255g3Ju
 Z3xCePON0D3s5yfsKeafyCQQf41eMXrHqEB1zc1+gbo4B6TsAmLu/NxWDqnBZjSVpzUe
 E9iqGmSvITH9CekP4EGu+CzWt8wc5EJDyg14Y6RcNhnfLt0Mfi/OE+gXdRyfpacvUzig
 j5NxrSiJ4rzZIQ+JctD5VQjjmkmR1CrYPjBoAgDM2UOOzz6isu+UG1Gn0IdiAMYrhipU
 jy53ddhfIhV16GR6LhSTWJGrbIiGBoFJn+3t0m6QPEEBBVgsTCKheXuuQd5zKQu3UzZa
 bbow==
X-Gm-Message-State: APuU4Z9LKOZ/vh0SNifGVMDR0JbXDoH8frtoPulRdaII/MXWy9hKsem2
 vibLQmyQcxXhhhcamVm/F14vH1Au2ll+ACXQILxIGYuxbnr9+a/s2exe/AuJTd7s
X-Gm-Gg: AZFdTZeLGWRz/Rdjod44z+rBNKu+7wgJML+9UvdHWrASRZxsY7R50MxwyrL5HKC1rWx
 qbXXqsVpTT6tRIqlCRK2TjrGppBLI92lSYHAc4w5cCrYHa2CE+ciFPzhH6//AGotE28X+mxTntq
 vtOHX/4kHXisaVTyxGz6SoBj8YZvCxmCzAfO1kfANuWtcVe5opwojpyMHR8neFw21DuNLI6MlNh
 mO6TZ6Jb53+ibMABEQogcJmJTCgaYsVCznFfleEP4faE4UAuCq1XuJwoMwePNhiSyTd/knbOGJJ
 FeKr9eqZImPGyVUh0OVJ3y0JsCg1q3TxxgMT2Z0BEGisGXco/YEflJQ31ceOPhWM4hjsMAsLWkn
 GHsrczMovtFMtJJ3eVFTc4ijZnL6lzECnLYx0bYN3ykyxvCTFxWai7DBbti3eEeCpPKuBt9t1oz
 jnyXXzTTqGcO/Nub7GU4tsfZXW/ul44kgPnWg6H12bJ+uNEDWEGUiavkn0TV8ScqNYQ9FQohAUC
 0fGH/NSh6zwLo7Jv2PhASiihe3sJ7UjanEVDgqtnXW4KCGXqA49MUwH7Y0uEMWQfR2j6+c7e1HE
 1lcA18hoZbcRUhiJET8ZjsGZ5brLCc20EKO4P1YTCJ9zn6at6U6h5w/eC4aEt5GNITTAbEA37YX
 JIf7V7OCLqcc0PM3+McV+CuBAwcHgt2SFCQbR0Xv3B4QsNfIEXBwezV2Jw70M89ERf+OCRUWwHn
 YY3xpv1kmiWWCgB/VV6tUFiOFIptaDuF9ADd49NFDZz28F3tDliAU1+659x47Y0S8QltsvQzjWG
 nL+
X-Received: by 2002:a05:6808:4f28:b0:4e9:69e9:59c3 with SMTP id
 5614622812f47-57a0ccd1849mr30239583b6e.67.1795935285993; 
 Sat, 28 Nov 2026 22:54:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 23:54:34 -0700
Subject: [PATCH v2 03/11] net: fastboot: preserve UDP reply cache across Query
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-3-2cac7858b38f@gmail.com>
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

A Query can resynchronize the host with the next expected sequence
number. If its reply replaces the saved Fastboot response, retransmitting
the preceding request receives the Query packet instead of the cached
response.

Build the Query reply separately and keep the last sequenced response
available for retransmission.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 net/fastboot-udp-common.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/fastboot-udp-common.c b/net/fastboot-udp-common.c
index ce26ece494c..a45551700de 100644
--- a/net/fastboot-udp-common.c
+++ b/net/fastboot-udp-common.c
@@ -30,6 +30,8 @@ static unsigned short sequence_number = 1;
 static const unsigned short packet_size = PACKET_SIZE;
 static const unsigned short udp_version = 1;
 
+static uchar tx_packet[PACKET_SIZE];
+
 /* Keep track of last packet for resubmission */
 static uchar last_packet[PACKET_SIZE];
 static unsigned int last_packet_len;
@@ -51,7 +53,7 @@ static void fastboot_udp_send_response(const char *response)
 		.seq = htons(sequence_number)
 	};
 	++sequence_number;
-	packet = last_packet;
+	packet = tx_packet;
 	packet_base = packet;
 
 	/* Write headers */
@@ -64,6 +66,7 @@ static void fastboot_udp_send_response(const char *response)
 	len = packet - packet_base;
 
 	last_packet_len = len;
+	memcpy(last_packet, packet_base, len);
 	fastboot_udp_output(packet_base, len);
 }
 
@@ -118,7 +121,7 @@ static void fastboot_send(struct fastboot_header header, char *fastboot_data,
 	 * We will always be sending some sort of packet, so
 	 * cobble together the packet headers now.
 	 */
-	packet = last_packet;
+	packet = tx_packet;
 	packet_base = packet;
 
 	/* Resend last packet */
@@ -204,7 +207,10 @@ static void fastboot_send(struct fastboot_header header, char *fastboot_data,
 
 	len = packet - packet_base;
 
-	last_packet_len = len;
+	if (header.id != FASTBOOT_QUERY) {
+		last_packet_len = len;
+		memcpy(last_packet, packet_base, len);
+	}
 	fastboot_udp_output(packet_base, len);
 
 	fastboot_handle_boot(cmd, strncmp("OKAY", response, 4) == 0);

-- 
2.53.0

