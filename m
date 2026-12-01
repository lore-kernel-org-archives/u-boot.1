Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C92606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mJu+yWyY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVtlK92D
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A84881ECC;
	Tue,  1 Dec 2026 21:33:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GWrPb85z1tEL; Tue,  1 Dec 2026 21:33:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9D73E81EB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160807;
	b=YVvd93tKszuceH6u8F8xXAo6dXDypzKr969snOWsKTt1im/SPWJ5LTsuA5a26WaZ5CP6
	 LAMCky1qvLLqcrPzK6KuP6pqRAJUKW7gnwe6fSO68BtLYFESDjlBTrlUi1uB9SwRymgLe
	 IUcY4sNpDmWRXHTbvtz+swWz694Q0wxY4p7GnbsBTMPVEiuhJ8RsnqS7LEncpbxDV/7ZU
	 jdLSAiAy8ttIDmgbQ7cDZpo58oOPI+NY1FptAEL+jbO/NHYYMMbCd/MmN39a3192JO2Pm
	 Rq+VEUY6nHmdfZ5stPLmX8EsOgB+FvHZgJ8PO7azVPXXwzri8HoD2PQWItWGzhl2gLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160807;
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
	b=rwMfpoIc5Dx6NlcrxoEQyKAPhT0Hw/eVQs46BYNdhPpS+RiXanzXhVQp96Q3MkwDpiAU
	 +eJHomqvGiI8hfYyJynxhUBC0yrMv68SnUd+PUnpbXTlSrXF4Vxi8F0loPa1e7uXFTi1K
	 8P4p0tOkFqEgZg+cHTE0AImsFVyDs2GmTqr8JAaFVt1sNy513+YsMz0ZSQkDshJImh945
	 g8eZyNmvqncRg7AyNyCxJ5yHIM7nbWvETP1kROu1NLw0vwoWO+g5kCrY4XagE+Xnu6mLg
	 u8/2fd6T1HhcUpb9fu3d8vJdoq3IPyLxVnb6/rwBZnsPvJnvkYev6Y60qv7gtvdVAKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160807;
	bh=L/ghJAMbE/f4WIuB1TP2PMt6WQh/xj68xg1kWIdKwzM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mJu+yWyYguYhwPxxmvYoqsurWt/YCnmpYEIO5R0P4TUuyrx1UmwfTLjIhOo90Tm7q
	 coRRbLdT9L6sAEPrDopA+z678njZLZiyALdcb0E6Mjq3cjizPbppXUho7kEzTyHcP4
	 sTGGJGa8QMODXJRbFlGE6Bmz6NqvDvvBDoHI0GqXp0OxNXVz6THciUIdOdJC/AAvtE
	 xJZXPzLs8slKPMUVa1zGQs+uXUFjfWhfwDVjmTdZWlhGIb3XV03aMa576uyqXrFE4v
	 pKctQJyu7vu7u+JDRVCMoXBTzywMXgtqNzRBUexBObWIqokbykP1rc/GyHm05CRd3p
	 Fh68DwT9MkJFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D73E81EB0;
	Tue,  1 Dec 2026 21:33:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9273EAFC
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 901BA4008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TjUb-2NQ17Yl for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BE2CE4016B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rVtlK92D
Received: from mail-ot1-x329.google.com (mail-ot1-x329.google.com
 [IPv6:2607:f8b0:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BE2CE4016B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:22 +0000 (UTC)
Received: by mail-ot1-x329.google.com with SMTP id
 46e09a7af769-8451a619da7so7385320a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160801; x=1796765601;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L/ghJAMbE/f4WIuB1TP2PMt6WQh/xj68xg1kWIdKwzM=;
 b=rVtlK92DchJKluCEeLER4ONcswE/XQdeBO4Lui4u85tdogtIff4ugqq/Hp0hWFN+Ni
 9m1CoV1uio3Cqh+RhuPdj1JlhCt1BSDqb6owsw6TJZ99HO6QiZgGvTGyyXAcxErhYfqd
 vC0oBU639s4O6F3YC0pGAI5AA+dfFZqwAzKozSeZ09lfh/tnkVeVJhjjWj3uZ4z3LrM+
 uv7bnRAf5lWUHl0loJbE4lloYwahwi+EzerOs5jW0Z0FSkqtyqvf4riR6MPQu6R4/nUo
 BWC7dSAVPRyZ8jpBn1hQBSI5xxt69raagRmb/Xzg+jc3Zrm1cCe56dXtuWs/FoJRV2Aq
 alcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160801; x=1796765601;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L/ghJAMbE/f4WIuB1TP2PMt6WQh/xj68xg1kWIdKwzM=;
 b=rdv+5ohY8QlQxE5jDrVOueH9non3sW4ce9m9/0wDPoWzZa20DQ/8Fo72HVqbDJLL1z
 UpQDr0HOzUSuVm0Emlva1v23lGhUB5m8CNVcCgQlw5Iupl2FfA4nPwUVVm0P6VCu5EvM
 L+xBIjrT3XEQP6BXwfCcS9lL4FddqpXw3Cssxtq1cWJRJdN3FLexq5T+57z5RcwIOBG1
 eoLyt4ARhIb5VlbXoj2TpHYYJyo32+u5cFyIY1An8Nu21+N6XIW2cKs4oZrl/WtnFP/P
 UvniUBYuaSKkEWJyiVl+9AKbCO8cVqJtZMT5jQv75QHokRAS/OyQ6+RbSfdnvhazAqfv
 FQpw==
X-Gm-Message-State: APuU4Z+qeKta51/zkGscro/XF+SLEJ8lMchu1nInPViXmqaqJ83ZQRkQ
 M++IXE/oHWBmJycmxWirIwulyDDsj0UnNMeGm4y07Ud9YAiOy+HZ3cqBpKbVc9ZrX4UWGg==
X-Gm-Gg: AZFdTZd6KHIegIdL1Q8tIaEOoJquoeS/U4H6j4Q5DozOwkD1Dyg8PJse4jX6qkYQyVI
 Px8mpmMyk0MzJoJqIPf05SE8zQ2UQvFX6eg5WF0EsQFH/WUyOnGgkj0Mj56KiogTlL4qbWmonNs
 osm/Yrsu6lxr/kJsynXJvTZLXLU6AmBcKo6YBCp0+6w/RU5uecaXmFQMlHG8u8I+tnz6PBPpRsC
 V87ve9QT5oiB0doGOANlVTvZKH0J9e6HnSs2ipJMVIx86YMXp11iMtkEeb0J1NplK8L60H42ltf
 Mw/zJTjbUsOPn74ZzPn66r78kfIoFB48bf5NvccWb6G/PsjKZLoI9TSxM21zlG4dmONh7uAN2Sx
 msmxiF8LAF4PGmtCy2PCVPlNLQhGbUEJdG0V975+rKTdfPmzSwE+7g2Oren6yj8ER03EX3RSpjE
 MhhgKAoVIluIm2ZnCg0FbCuix+qBOsIT+j0JJeevFSGdlvVDQNfxX5chX/XZhgbtYgrFVlo+LdA
 4s60AdCtaGfT3jpIyx+0iouoSR8TlV07z+rPGtxWIeMOrpmLPBt5GGN7EsKdR90fJ0w+sf/0yLb
 XOOqWyo0scPDv+vgDcr34uZySpmqMWChhNcOFYdAWJr8qt52UOFc96L6zOll7KYq6z30PyyuW0n
 VS/J88amTr2ghP5zs6mKH+sWdOtdk+fuoEZXXLkoU+wlfRf2cSf/pfMce5bv8uAMrvWBPBxl6ND
 Ms4HxobxpJ80L5n9kauG9AqQIsYsjABTxCQA8VcMSHM2/Lsb0H1+Dmug==
X-Received: by 2002:a05:6830:438c:b0:81f:b957:abba with SMTP id
 46e09a7af769-863159cdd17mr48080756a34.23.1796160801626; 
 Tue, 01 Dec 2026 13:33:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:32:44 -0700
Subject: [PATCH v3 03/11] net: fastboot: preserve UDP reply cache across Query
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-3-bcde28f6d2f2@gmail.com>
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

