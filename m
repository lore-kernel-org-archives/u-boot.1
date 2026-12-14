Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD48606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 05:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xLpJefmK;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XLnBQrZZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7967A606EF;
	Mon, 14 Dec 2026 05:21:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ASjIhJDTK-tB; Mon, 14 Dec 2026 05:21:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FD47606DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797225697;
	b=IwtXs2k/xZJuvBI6C2cJ4QKLw39UZnloOZCmn7SFBsELj470ZvNuvki6GZ+9XxP6Z9IT
	 XyHSvs4VbQV7XrLEsgNAjcDHR4ciXUACX6h5n/BvCbACYBwXl+QUZ+o7yC/rxa4JoebLP
	 HGvcgMyaXsJp85kF5Z9aAGmChqjkyIHa32uqvp29gu40ZE0x/LLitd61OPBPfM70N2Yzz
	 hE5mI7T8YvCJqYa8y+tYMrG2oAS4tJX8qFimrr1xjqdxIoKSMIRsdBffl/LpweXULdWjQ
	 e2zZD2DEOr3S0RBAfeUR35fbTgB+yTk4nKMmcuu2fUiJTejylepYarbYuYdeHyICDnQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797225697;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=JdRORbnKvLfnz08DxjMfzbQCihPxLoQzaSgcokIn0QM=;
	b=c9hXS9X49CS9EsP/2Jk1dm80apUcMskLT2Xwo5QLqPXoPJMwXxux1t9bVPqzJ0eWXlz5
	 g+6HZGyE+bkgiHs9j+TzK0jWs7Z3xmA8Z23htX/k3ep/QH6PjG+oreTMpVgABcwGEVCsP
	 z/kPFrpov7x++KsZlo1MHwupSh6OmdvcPjNO7/2rwuIR+JeWiiyJGsXspzo5RbfvHNuap
	 dRokZwlbEg7SmPN8nWzGxe8q/7I361sC0bewwKRYbWFfxHc7fKoDNDyezDCt+OEDUGLIl
	 FLj9MKog/qRhYWgg/sRb4j1iDjz7Lm69wglrMYX/l4xQdJmct8usxfdchz0kHeMK/JQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797225697;
	bh=JdRORbnKvLfnz08DxjMfzbQCihPxLoQzaSgcokIn0QM=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xLpJefmKZb4BdOnLve09SmR3eKaewYKQt3sZMc9mg8tPUL8Ga06czyM60WFKxKX9t
	 OgADm0MkaHp2i6Ysrk0letPEOcgp70cKNluOH+jx2mv33B4vhv2dA7kb4xj17c2WAm
	 QWBhpBiV2Y60JNc/mTTuUKSUh2RGswFYjHxTDy9S9GvyFE4avwSLPcVoZ1zZW1dejC
	 A8gGSuXb4YbK45lqhmO+RP9lLshOD9oA66o/pYqjI9W+9sUYtkdnirHwn3A2DPEh8C
	 SscVfRyOCGh8Wr+e5Uivqf9afzUo6jyW1f30iwYZhzI5nMG9k3jVokfahYlEJL19Nf
	 w3LeUFBrw88DQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FD47606DB;
	Mon, 14 Dec 2026 05:21:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F2B5372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:21:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 54DF740B26
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:21:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ytHn5OrVQmlJ for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 05:21:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4C42040B05
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=XLnBQrZZ
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com
 [IPv6:2607:f8b0:4864:20::132c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C42040B05
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:21:33 +0000 (UTC)
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso7758511eec.0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797225693; x=1797830493;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JdRORbnKvLfnz08DxjMfzbQCihPxLoQzaSgcokIn0QM=;
 b=XLnBQrZZH2QgR7gc2hDtOnnqzhRBTEV6hKQ6APLNmlJaE3wrpLUFbte+6ACY3u3PW3
 oVlyl+dynpj9mknae5juABcxgahlxPjWZ9d55fDLzDwelfj1I/qZoxIBIwbbJLy40YBu
 /J2jDI5159Ys3t/MhruWGWZEN437WNlfG8Yvs7HaZNfgrCzMXCqjTBp30h2lvAUUws+r
 kutU5Oe2+/0mmnM5ZUCxbScCjbhljJf3cgNHVyeyTA7cr8Uq+BfAMT8jHna6L9wxmPVc
 8WmaC/tUNpHKpDbXKVQl5gMOLM3rNHxcXBSyCDqS8cIDPG7cCzNoL46vkcz4/f69aODc
 oZYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797225693; x=1797830493;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JdRORbnKvLfnz08DxjMfzbQCihPxLoQzaSgcokIn0QM=;
 b=njoURtYsaA64QSsUt3wQVWWgfy0xOe2J+zm1bKNz3HqX9OTXhpevl2bBNYDsW12GCc
 INAzBNYgdvGbd5Uu/GhnKhbk5rvYVBFtrMbESmPWEiMR/4gICCAiOqSmSyJfEM65iKU/
 Xd1ayj0WirJk229kVGwsUb5Q5+FDzks1Y+LHO67DznxrE/nY9W8pQR5fF1zrPBhrTGXg
 n1KtYiwA+2Efh5fx0LvGRowcx7AocUvJJzfXHrMJgHpgJLrKs48OC0G1BhZdKObvWFU8
 5etX/s3HC3hKESu+qVw2Zv2YFbMN929+o56kF+mOtQf4yIaX1o96BrNZh52Ty1Cp1GXo
 3XAA==
X-Gm-Message-State: AB4q+uFoYDyGBFDYNAzHfPtjCl6gnIzHSOS50wUGpm2bgyca25O3w9dR
 SuSabW0GnqLfiKp2/L13WDvi2rVeOrWRHIz5icXoj69QlsMIS5qJMNMo51yBXye9/vWhgKeVxay
 SimvLAsU=
X-Gm-Gg: AZFdTZemYA5Ee9ux5z9VJfyAgXnvxGq1TGMbLDKdWvwjD65g+0DMcjGj0STk9TbTG0d
 x0WqQK9NDyqgQ26qmRzQe2lduI43V8bU+jvdQ8L/+dQCnapUYAo5JHt0PKWWUIDmFiouuhWoXVr
 6vfKdgOK7chTOrTuoAziHhOlUxzGzarCXfjqd05Xx3uFnq9Lj1t9RChGFFSLBQvLrl9hHzy15fF
 8KXoFrKjFTiuSwc1sTdnQIXXRnQwqLQFei+h41VrE03pNsyKk2vY3cakr+/ugegSRUEgr6Ncn0h
 1VLBCfFi/1E82NhhZjtHVunx+9VNuwwcQSjD/jX8aRXn1e0S5FsYeFX9sfIRMMEmjE1VRz5WhHy
 iNl7h+iyLOYgJ+zhNnJuOOmN4TxNbeMeLK7rlMwCMXj164wlBd6tkUTwO0ccCmGtMkfYxgzxbHX
 CP+s9kzT7XlHJT/btY3FQnBccwRKydqrLi4vE1e7bhU/5x36wQmv6ByINn5vkmoEkUPowYsC/ra
 uMRXhjtso+kz+Z9HHIXv2uMsjNSmTax6s9ysVAQftUGdHyZNDR+PakxWVHZ4RKWtg4OhXJcZlRM
 NOBccd8KDD9Yn+3VIFh52VhcAh1ehS33ygVn6He/VPqA+MwiFNsY1ViYk9fcztRzZxPXwN30NA4
 F7WhfH9aKRA==
X-Received: by 2002:a05:7300:8188:b0:384:e31e:3c58 with SMTP id
 5a478bee46e88-389fc978eb3mr7552179eec.33.1797225692779; 
 Sun, 13 Dec 2026 21:21:32 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:59a7:2a59:715a:3b52])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f772f97asm25830155eec.28.2026.12.13.21.21.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 21:21:32 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Sun, 13 Dec 2026 21:21:32 -0800
Subject: [PATCH next] net: lwip: dhcp6: add optional dhcp6_timeout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-lwip-dhcp6-timeout-v1-1-7ffd3f00d0c8@wkennington.com>
X-B4-Tracking: v=1; b=H4sIANt8H2sC/x3MywqEMAxA0V+RrCdgKkbxV2QWPuIY0Fra+gDx3
 y2zPIt7bwjiVQI02Q1eDg262QT6ZDDMnf0J6pgMJjdMhgpcTnU4zoNjjLrKtkesmPuu5rokmiC
 Fzsuk13/agpUrwvd5Xl+ja7JqAAAA
X-Change-ID: 20261213-lwip-dhcp6-timeout-766ba868511f
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.14.3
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow overriding DHCP6_TIMEOUT_MS via the dhcp6_timeout environment
variable (in ms), parsed strictly with net_lwip_parse_decimal() and
falling back to DHCP6_TIMEOUT_MS when unset, empty, or 0. This bounds
one attempt to get a reply, not the 15 s DAD waits.

Count the limit from the first Solicit instead of from the start of the
attempt. That Solicit is sent after a random delay of up to a second, so
a shorter limit could otherwise run out before anything was sent. The
default limit is counted the same way.

Document dhcp6_timeout in doc/usage/environment.rst and add a sandbox
test.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 doc/usage/environment.rst |  9 +++++++
 net/lwip/dhcp6.c          | 27 +++++++++++++++++----
 test/dm/lwip_ipv6.c       | 60 ++++++++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 91 insertions(+), 5 deletions(-)

diff --git a/doc/usage/environment.rst b/doc/usage/environment.rst
index d64e78cf041..6f823b90f34 100644
--- a/doc/usage/environment.rst
+++ b/doc/usage/environment.rst
@@ -218,6 +218,15 @@ autoload
     configuration from the BOOTP server, but not try to
     load any image.
 
+dhcp6_timeout
+    Optional time limit for one lwIP dhcp6 attempt to get a reply, given
+    as an unsigned 32-bit decimal number of milliseconds. It counts from
+    the first Solicit, which is sent after a random delay of up to one
+    second. When unset, empty, or 0, it defaults to
+    (3 + 5 * CONFIG_NET_RETRY_COUNT) seconds. This does not bound the
+    15 second duplicate-address detection waits. Invalid values fail
+    dhcp6.
+
 fdt_high
     if set this restricts the maximum address that the
     flattened device tree will be copied into upon boot.
diff --git a/net/lwip/dhcp6.c b/net/lwip/dhcp6.c
index 034a76442ef..f6ab91e044c 100644
--- a/net/lwip/dhcp6.c
+++ b/net/lwip/dhcp6.c
@@ -702,9 +702,22 @@ failed:
 
 static int dhcp6_acquire(struct dhcp6_client *client)
 {
-	ulong start;
+	const char *timeout_env = env_get("dhcp6_timeout");
+	unsigned int timeout_val = 0;
+	ulong timeout_ms = DHCP6_TIMEOUT_MS;
+	ulong start, delay;
 	int ret;
 
+	if (timeout_env && *timeout_env) {
+		if (net_lwip_parse_decimal(timeout_env, strlen(timeout_env),
+					   U32_MAX, &timeout_val)) {
+			log_err("error: invalid dhcp6_timeout\n");
+			return -EINVAL;
+		}
+		if (timeout_val)
+			timeout_ms = timeout_val;
+	}
+
 	ret = net_lwip_ip6_start(&client->net);
 	if (ret)
 		return ret;
@@ -719,8 +732,14 @@ static int dhcp6_acquire(struct dhcp6_client *client)
 	client->iaid = get_unaligned_be32(client->duid + 6);
 	dhcp6_begin(client, DHCP6_SOLICIT);
 	start = get_timer(0);
-	/* Randomize the first solicitation to avoid synchronized boot storms. */
-	client->next_send += (rand() % 1000) * 1000;
+	/*
+	 * Randomize the first solicitation to avoid synchronized boot storms.
+	 * Count the time limit from when it is sent, so that a short limit
+	 * cannot run out before anything has been asked.
+	 */
+	delay = rand() % 1000;
+	client->next_send += delay * 1000;
+	timeout_ms += delay;
 	while (!client->done) {
 		if (ctrlc())
 			return -EINTR;
@@ -729,7 +748,7 @@ static int dhcp6_acquire(struct dhcp6_client *client)
 			return ret;
 		if (client->done)
 			break;
-		if (get_timer(start) >= DHCP6_TIMEOUT_MS)
+		if (get_timer(start) >= timeout_ms)
 			return -ETIMEDOUT;
 		if (client->message == DHCP6_SOLICIT && client->offer.server_len &&
 		    (client->offer.preference == 255 || get_timer_us(0) >= client->next_send))
diff --git a/test/dm/lwip_ipv6.c b/test/dm/lwip_ipv6.c
index 7a48b33dac9..43d6442fe41 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -62,6 +62,8 @@ struct ip6_test {
 	bool drop_dns;
 	ip6_addr_t last_dns;
 	unsigned int dhcp_solicits;
+	bool drop_dhcp;
+	ulong dhcp_drop_step_ms;
 	unsigned int dhcp_requests;
 	unsigned int dhcp_declines;
 	unsigned int dhcp_renews;
@@ -472,6 +474,11 @@ static int ip6_test_dhcp_reply(struct udevice *dev, struct ip6_hdr *ip)
 				get_unaligned_be32(query) & 0xffffff;
 		}
 		test->dhcp_solicits++;
+		if (test->drop_dhcp) {
+			if (test->dhcp_drop_step_ms)
+				timer_test_add_offset(test->dhcp_drop_step_ms);
+			return 0;
+		}
 		if (test->solmax && test->dhcp_solicits == 10)
 			console_in_puts("\x03");
 		if (test->solmax && test->dhcp_solicits > 2)
@@ -1209,7 +1216,7 @@ static int ip6_test_run(struct unit_test_state *uts,
 		"autoload", "autostart", "bootfile", "pxe_configfile", "tftpdstp",
 		"ncip", "ncip6", "ncinport", "ncoutport", "ntpserverip",
 		"tftpsrcp", "tftpblocksize", "tftpwindowsize", "tftptimeout",
-		"tftptimeoutcountmax",
+		"tftptimeoutcountmax", "dhcp6_timeout",
 	};
 	struct ip6_test test = {};
 #if CONFIG_IS_ENABLED(WGET)
@@ -1246,6 +1253,7 @@ static int ip6_test_run(struct unit_test_state *uts,
 	env_set("tftpwindowsize", NULL);
 	env_set("tftptimeout", NULL);
 	env_set("tftptimeoutcountmax", NULL);
+	env_set("dhcp6_timeout", NULL);
 	sandbox_eth_set_priv(0, &test);
 	sandbox_eth_set_tx_handler(0, ip6_test_tx);
 	ctrlc_state = disable_ctrlc(0);
@@ -3284,3 +3292,53 @@ static int dm_test_lwip_ip6_lifetimes(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_lwip_ip6_lifetimes, UTF_SCAN_FDT);
 #endif
+
+static int ip6_test_dhcp6_timeout(struct unit_test_state *uts,
+				  struct ip6_test *test)
+{
+	unsigned int i;
+	ulong start;
+
+	if (!CONFIG_IS_ENABLED(CMD_DHCP6))
+		return -EAGAIN;
+
+	ut_assertok(env_set("autoload", "no"));
+
+	/* A value that is not a decimal number fails before any Solicit. */
+	ut_assertok(env_set("dhcp6_timeout", "notanum"));
+	ut_asserteq(CMD_RET_FAILURE, run_command("dhcp6", 0));
+	ut_asserteq(0, test->dhcp_solicits);
+
+	/* The limit ends an attempt that no server answers. */
+	ut_assertok(env_set("dhcp6_timeout", "1500"));
+	test->drop_dhcp = true;
+	test->dhcp_drop_step_ms = 1000;
+	start = get_timer(0);
+	ut_asserteq(CMD_RET_FAILURE, run_command("dhcp6", 0));
+	ut_assert(test->dhcp_solicits >= 1);
+	ut_assert(get_timer(start) < 10000);
+
+	/*
+	 * The first Solicit waits for a random delay of up to a second. A
+	 * limit shorter than that must still let it go out.
+	 */
+	ut_assertok(env_set("dhcp6_timeout", "200"));
+	test->dhcp_drop_step_ms = 200;
+	for (i = 0; i < 5; i++) {
+		test->dhcp_solicits = 0;
+		ut_asserteq(CMD_RET_FAILURE, run_command("dhcp6", 0));
+		ut_asserteq(1, test->dhcp_solicits);
+	}
+
+	/* 0 selects the default limit. */
+	test->drop_dhcp = false;
+	ut_assertok(env_set("dhcp6_timeout", "0"));
+	ut_assertok(run_command("dhcp6", 0));
+	return 0;
+}
+
+static int dm_test_lwip_ip6_dhcp6_timeout(struct unit_test_state *uts)
+{
+	return ip6_test_run(uts, ip6_test_dhcp6_timeout);
+}
+DM_TEST(dm_test_lwip_ip6_dhcp6_timeout, UTF_SCAN_FDT);

---
base-commit: e6b2e81e44a2945881c2f7982f9fdc49c4b796e0
change-id: 20261213-lwip-dhcp6-timeout-766ba868511f

Thanks,
-- 
William A. Kennington III <william@wkennington.com>

