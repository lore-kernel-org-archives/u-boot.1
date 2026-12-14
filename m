Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C41606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 06:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bI50SDvN;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yXjApY+V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD31640CF1;
	Mon, 14 Dec 2026 06:24:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SB8NxqtXKwUp; Mon, 14 Dec 2026 06:24:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8D4BA40BE0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797229491;
	b=GamFRFmsseTg09AGiELr75LUKTt3fqup5AcwTWnuiHm3ywZRX9mQG+CCq4hP2DzL7qt3
	 wFOnpIcCQYOlh9O8WEaBEoUIg8yAO+E84adAf2tjOhlTOPQ/Ld7RmnX1L5XVIwwZBxO21
	 Yl3MOYg+255bYQzR3AHjLD2HUXtQeTCSU1IhxUpqrNaqI4Myo3n1fw56663jxLgYxcqFA
	 djG7Q5UScdlyzOywxG8GJJ2FXP/GvKQLmfLBY8VmIauy4uABb3oxkyElkfXh0S0aA4v0z
	 kJmHb4WqldGPo7A7TTGcnt6SfrSLrD0rXRXG7s7oVEhvRBJ5gMXRz9uGO8SiUCozuQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797229491;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=/dg8BekPntosOQEZDutnEiSCeg2zEUg26+vhefBK1KA=;
	b=kRXQ79XEVi+3xPCAIQmhkwNqjPYOCnVgudAKr80X7qXzZtiuNIabUZ36sDGjHfkNeukb
	 ALVAVyJHX9UODRuhUNxTM0lEbIXmQsnRs7/rgX6CzoFSs5gVdx3hfwT3szM0Qe383l+Sg
	 1eTxWt7AQ7HQUXoFVbcUygVfqW4o1cEO+N1FoJSC/OKg/7h07IFSO97MSVvTTw/kfIR9m
	 Sl5KlCxjtySkWTWmFNlj+BIoe5n30rBrwdHZ0t5/8j21UxaynMHkEx4uWiIhXm1MuuwZp
	 +7jbY/zndsdpXSzdihBuaBj6bwOMiydRT6DaHfB9nz2sNt90WdHzxMxjgWpEKZsQopA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797229491;
	bh=/dg8BekPntosOQEZDutnEiSCeg2zEUg26+vhefBK1KA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bI50SDvNAkPaaYXXfKBTmCWo6XOkHHHsEZVGrobusKa1P031oqPkrpJiTU4EbPch/
	 8lv5ZjlPU8ebzSchrbFp6wssvzdsYxOtHkn21dqtbmTNss2IuG+zeBftslCkCu0B2Y
	 0LxyEJsrBfdOa/UPzDk8GAjn4SMmPzYJyylzgbJ+3bNmVFZy6UGD4+x5EC/Td2wvlw
	 yLWZQktzVQ6uR2l9fVlhF5PbJZKD51LnMX2qJw6maxS+aOzpuu9Vf6rknQsqR8mjC6
	 uiycOhnUBn/tLhBsYO5Xeaw9olMfPnrbu2mY7u99PNe1DQqmbzRUD7EKvwXwe6Qukc
	 nMeIzUPzCO1Kg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8D4BA40BE0;
	Mon, 14 Dec 2026 06:24:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B9ECC4AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AB9F140189
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 73lqVhZLSR_z for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 06:24:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B5D14400A1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=yXjApY+V
Received: from mail-dy1-x132a.google.com (mail-dy1-x132a.google.com
 [IPv6:2607:f8b0:4864:20::132a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B5D14400A1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:40 +0000 (UTC)
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38a1c3c51bfso862294eec.1
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 22:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797229480; x=1797834280;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/dg8BekPntosOQEZDutnEiSCeg2zEUg26+vhefBK1KA=;
 b=yXjApY+VzIDRgW32VsoQdwoCJq9M8oXhD9iyH9RemjnQqInUEBMMgwpeqmA7G5lwxf
 m1+p11wbJrVD71CZQmsOAmGerXXXmKcW59Emw2z4xrGs3FcEbbzkZVb25N0AcVQS6JcE
 kBrpkuom1pEyVfYixk28HIHb+wyfNMZqKOuAdRmJF3CmWJTeG1c6SqsCMkM72szh4shE
 4N2l0Sf5yWeyadqRUjURXNkF6R82qkp6BlhLl2DUK/W19qi1tRre5X3rkTp1NDO+maek
 urheEB8DVYDVTKOy0t0aG6iakDueEKXWZMSVpUqXTOMcCD3oXPH0HO+bVbE7ESMiS2qe
 Wiyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229480; x=1797834280;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/dg8BekPntosOQEZDutnEiSCeg2zEUg26+vhefBK1KA=;
 b=tXsOEL/W2AS/FE9efmEUfmK4FmrLrjN9fXBETIWpmgfXAmxgPtyC3M6lg9qG9y9Ah1
 jj2uCAsK9W78ORP+bkTt9XJH0N97k2bZ4PX6T0VA590oaDkT6EYIm7a/M5/rq7kyzXv6
 MnZQjiqpL57faEy5IvYjqhPTBXF2WhsnWByXYn3BOWqZj6CyfPDQniWH8nJAV71Vbcpl
 +JufsMbj2akVeEZ27zcdIyCflVUYIsc/p6i2YsgQ/5O8Va/6aMcEU/49TklBc1EMel5B
 6isAD57BzY2Qy4qehN6mOIMSQszLq62ukXqLM0c+btJQgDzHJCkGIRhx6BtMM0lzIpeq
 0gIQ==
X-Gm-Message-State: AB4q+uFfWo92xQhnsLRTlIrlvhJWtqjXx3jTswQnI43vkxBUNfMb1ozI
 KOD3pTSYLf3cUM0QaLU/OoMYF12G15M1oKR2Lry1XP/JxsoWcf1shuQ8NFQImATsiSc=
X-Gm-Gg: AZFdTZcc9ASQqzo0Oa6v6PZB59Snuafnbx6f2RLrV2VCJtu7Z5fKV+DhrtgDW2WSSE8
 C5MvUXQz07XDerd4RO+rrWWOk3W29gFAKJMKA5rOWc82/RDdcQ9uk/t/GqYvfPHHfmrV+/in4mi
 HLrUmPWeOeQGSwswhaL8XRa1kF6ADtCuc3Mks4hMRoggikbwFI4KXeesF9eUVkDuuAZKalyLDOB
 ISAkQh0Hp4rsY5MrAEP3ivExQqKZEKvqjqULuW8hv95BXGxWw8NY+ADUAJQeKat8lcmvZQXehRF
 k4iOwP7yhcvjkpSrxa8iDaQvk3lGnpDVjtHL9t5FmN4its1eo3l2Uft8xyKY9aPzzceX1Ra8Z4P
 VmIGb04S+bZEbsVCYAl9nCK95UpaHKG3c0p+DK67GoVt1o+IePOQSlpUFmKMW8Ta+ECYQiINsyJ
 uHdlJ3nI0pqBKIlPmKMK4DwRFqLgVMjgIOP3vBbOLkB4NqQvdq0016u+DmE8AciEL7Xn83PlANR
 umx0mKjE94PoByGSK5zshZDcwic49vC5I9ZDFtij0J5tAD2FmpUyqsoTmVqV4w95VhMRBfmXwLA
 7aQLQBHE+IuezOZ98AxNeWlQuiBATZPhybsvHj7wYmInVw2vwyX0JCtHrTa3hrLm7YbQES/loWj
 5AscPs/p2W7TY0arK7TonGE5swAF6zcA=
X-Received: by 2002:a05:7301:9c81:b0:386:c3c2:a37b with SMTP id
 5a478bee46e88-389fc804e6fmr6168322eec.4.1797229479409; 
 Sun, 13 Dec 2026 22:24:39 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:59a7:2a59:715a:3b52])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7714a03sm26680154eec.25.2026.12.13.22.24.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:24:39 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Sun, 13 Dec 2026 22:24:37 -0800
Subject: [PATCH next 2/4] net: lwip: wget: add optional wget_timeout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-lwip-wget-timeouts-v1-2-d2703271de50@wkennington.com>
References: <20261213-lwip-wget-timeouts-v1-0-d2703271de50@wkennington.com>
In-Reply-To: <20261213-lwip-wget-timeouts-v1-0-d2703271de50@wkennington.com>
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Igor Velkov <iav@iav.lv>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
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

Honor an optional wget_timeout environment variable giving an inactivity
stall timeout in milliseconds, parsed strictly with
net_lwip_parse_decimal(). It defaults to 0 (disabled), leaving existing
behavior unchanged when unset or empty. Note that lwIP's internal
HTTPC_POLL_TIMEOUT still caps idle sockets at 15 s.

Document wget_timeout in doc/usage/cmd/wget.rst and
doc/usage/environment.rst.

Add a sandbox test with a server that accepts the request and then goes
quiet, and for a value that is not a number.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 doc/usage/cmd/wget.rst    | 12 +++++++++
 doc/usage/environment.rst |  6 +++++
 net/lwip/wget.c           | 40 ++++++++++++++++++++++++++++--
 test/dm/lwip_ipv6.c       | 62 +++++++++++++++++++++++++++++++++++++++++------
 4 files changed, 110 insertions(+), 10 deletions(-)

diff --git a/doc/usage/cmd/wget.rst b/doc/usage/cmd/wget.rst
index d14b70844c7..e89451dc4c6 100644
--- a/doc/usage/cmd/wget.rst
+++ b/doc/usage/cmd/wget.rst
@@ -121,6 +121,18 @@ bytes written and deletes fileaddr. Each option may be given once.
 
 -s and -b need -o; a download into memory goes to the address given.
 
+Timeouts (lwIP only)
+~~~~~~~~~~~~~~~~~~~~
+
+The lwIP backend honors optional timeout variables given as unsigned 32-bit
+decimal values in milliseconds. Unset, empty, or 0 disables the timeout;
+non-decimal or out-of-range values fail the transfer.
+
+wget_timeout
+    inactivity timeout waiting for response headers or body data on a single
+    attempt. lwIP's internal HTTP client poll timeout still aborts idle
+    sockets after 15 seconds.
+
 
 Examples
 --------
diff --git a/doc/usage/environment.rst b/doc/usage/environment.rst
index d64e78cf041..4ce28651205 100644
--- a/doc/usage/environment.rst
+++ b/doc/usage/environment.rst
@@ -413,6 +413,12 @@ vlan
 
     Note: This appears not to be used in U-Boot. See `README.VLAN`.
 
+wget_timeout
+    Optional inactivity timeout for lwIP wget transfers, given as an unsigned
+    32-bit decimal number of milliseconds. Unset, empty, or 0 disables it,
+    though lwIP's internal HTTP client poll timeout still aborts idle sockets
+    after 15 seconds. Invalid values fail the transfer.
+
 bootpretryperiod
     Period during which BOOTP/DHCP sends retries.
     Unsigned value, in milliseconds. If not set, the period will
diff --git a/net/lwip/wget.c b/net/lwip/wget.c
index 573ce005ebd..1eea6ec3f0a 100644
--- a/net/lwip/wget.c
+++ b/net/lwip/wget.c
@@ -39,6 +39,7 @@ struct wget_ctx {
 	u64 size;
 	ulong prevsize;
 	ulong start_time;
+	ulong last_rx;
 	u64 content_len;
 	ulong hash_count;
 	ulong blocks;
@@ -277,6 +278,7 @@ static err_t httpc_recv_cb(void *arg, struct altcp_pcb *pcb, struct pbuf *pbuf,
 
 	if (!ctx->start_time)
 		ctx->start_time = get_timer(0);
+	ctx->last_rx = get_timer(0);
 
 	for (buf = pbuf; buf; buf = buf->next) {
 		int sret = store_block(ctx, buf->payload, buf->len);
@@ -457,6 +459,7 @@ static err_t httpc_headers_done_cb(httpc_state_t *connection, void *arg, struct
 		return ERR_BUF;
 	}
 
+	ctx->last_rx = get_timer(0);
 	ctx->content_len = content_len;
 
 	return ERR_OK;
@@ -479,8 +482,24 @@ static int httpc_err_to_errno(err_t err)
 	}
 }
 
+static int wget_parse_timeout(const char *name, ulong *out)
+{
+	const char *val = env_get(name);
+	unsigned int parsed;
+
+	*out = 0;
+	if (!val || !*val)
+		return 0;
+	if (net_lwip_parse_decimal(val, strlen(val), U32_MAX, &parsed)) {
+		log_err("error: invalid %s\n", name);
+		return -EINVAL;
+	}
+	*out = parsed;
+	return 0;
+}
+
 static int wget_handle_request(struct wget_ctx *ctx, bool is_https,
-			       struct net_lwip_ctx *net)
+			       struct net_lwip_ctx *net, ulong timeout_ms)
 {
 #if CONFIG_IS_ENABLED(WGET_HTTPS)
 	struct altcp_tls_config *tls_config = NULL;
@@ -566,6 +585,8 @@ static int wget_handle_request(struct wget_ctx *ctx, bool is_https,
 		goto out;
 	}
 
+	ctx->last_rx = get_timer(0);
+
 	while (!ctx->done) {
 		int poll_ret;
 
@@ -583,6 +604,16 @@ static int wget_handle_request(struct wget_ctx *ctx, bool is_https,
 			httpc_abort(state);
 			break;
 		}
+		if (!ctx->done && timeout_ms &&
+		    get_timer(ctx->last_rx) >= timeout_ms) {
+			if (!wget_info->silent)
+				log_err("\nwget timeout after %lu ms\n",
+					timeout_ms);
+			ctx->err = -ETIMEDOUT;
+			ctx->aborted = true;
+			httpc_abort(state);
+			break;
+		}
 	}
 
 	if (ctx->done == SUCCESS) {
@@ -606,6 +637,7 @@ int wget_do_request(ulong dst_addr, char *uri)
 {
 	struct net_lwip_ctx net = {};
 	struct wget_ctx ctx;
+	ulong timeout_ms;
 	bool is_https;
 	int ret;
 
@@ -616,6 +648,7 @@ int wget_do_request(ulong dst_addr, char *uri)
 	ctx.size = 0;
 	ctx.prevsize = 0;
 	ctx.start_time = 0;
+	ctx.last_rx = 0;
 	ctx.content_len = 0;
 	ctx.hash_count = 0;
 	ctx.blocks = 0;
@@ -626,6 +659,9 @@ int wget_do_request(ulong dst_addr, char *uri)
 #endif
 
 	ret = parse_url(uri, ctx.server_name, &ctx.port, &ctx.path, &is_https);
+	if (ret)
+		return ret;
+	ret = wget_parse_timeout("wget_timeout", &timeout_ms);
 	if (ret)
 		return ret;
 
@@ -636,7 +672,7 @@ int wget_do_request(ulong dst_addr, char *uri)
 	if (!wget_info)
 		wget_info = &default_wget_info;
 
-	ret = wget_handle_request(&ctx, is_https, &net);
+	ret = wget_handle_request(&ctx, is_https, &net, timeout_ms);
 
 	net_lwip_stop(&net);
 
diff --git a/test/dm/lwip_ipv6.c b/test/dm/lwip_ipv6.c
index e5d198d58e1..3981ff2a086 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -88,6 +88,9 @@ struct ip6_test {
 	bool console_no_reply;
 	const char *http_host;
 	const char *http_target;
+	unsigned int http_stall_count;
+	ulong http_stall_ms;
+	u32 http_req_ack;
 	bool empty_http;
 	const char *boot_url;
 	const char *renew_boot_url;
@@ -641,8 +644,8 @@ static int ip6_test_http_reply(struct udevice *dev, struct ip6_hdr *ip)
 		put_unaligned_be32(seq + 1, packet + 8);
 		packet[13] = 0x12;
 	} else if (len > header) {
-		const char *reply = test->empty_http ? empty : response;
-		size_t reply_len = strlen(reply);
+		const char *reply;
+		size_t reply_len;
 
 		if (!test->http_host ||
 		    !strnstr((char *)tcp + header, test->http_host, len - header) ||
@@ -650,11 +653,22 @@ static int ip6_test_http_reply(struct udevice *dev, struct ip6_hdr *ip)
 		     !strnstr((char *)tcp + header, test->http_target, len - header)))
 			return -EINVAL;
 		test->http_requests++;
-		put_unaligned_be32(1001, packet + 4);
-		put_unaligned_be32(seq + len - header, packet + 8);
-		packet[13] = 0x19;
-		memcpy(packet + 20, reply, reply_len);
-		size += reply_len;
+		test->http_req_ack = seq + len - header;
+		if (test->http_stall_count &&
+		    test->http_requests <= test->http_stall_count) {
+			put_unaligned_be32(1001, packet + 4);
+			put_unaligned_be32(test->http_req_ack, packet + 8);
+			packet[13] = 0x10;
+			timer_test_add_offset(test->http_stall_ms);
+		} else {
+			reply = test->empty_http ? empty : response;
+			reply_len = strlen(reply);
+			put_unaligned_be32(1001, packet + 4);
+			put_unaligned_be32(test->http_req_ack, packet + 8);
+			packet[13] = 0x19;
+			memcpy(packet + 20, reply, reply_len);
+			size += reply_len;
+		}
 	} else {
 		return 0;
 	}
@@ -1209,7 +1223,7 @@ static int ip6_test_run(struct unit_test_state *uts,
 		"autoload", "autostart", "bootfile", "pxe_configfile", "tftpdstp",
 		"ncip", "ncip6", "ncinport", "ncoutport", "ntpserverip",
 		"tftpsrcp", "tftpblocksize", "tftpwindowsize", "tftptimeout",
-		"tftptimeoutcountmax",
+		"tftptimeoutcountmax", "wget_timeout",
 	};
 	struct ip6_test test = {};
 #if CONFIG_IS_ENABLED(WGET)
@@ -1246,6 +1260,7 @@ static int ip6_test_run(struct unit_test_state *uts,
 	env_set("tftpwindowsize", NULL);
 	env_set("tftptimeout", NULL);
 	env_set("tftptimeoutcountmax", NULL);
+	env_set("wget_timeout", NULL);
 	sandbox_eth_set_priv(0, &test);
 	sandbox_eth_set_tx_handler(0, ip6_test_tx);
 	ctrlc_state = disable_ctrlc(0);
@@ -3313,4 +3328,35 @@ static int dm_test_lwip_ip6_wget_errno(struct unit_test_state *uts)
 	return ip6_test_run(uts, ip6_test_wget_errno);
 }
 DM_TEST(dm_test_lwip_ip6_wget_errno, UTF_SCAN_FDT);
+
+static int ip6_test_wget_timeout(struct unit_test_state *uts,
+				 struct ip6_test *test)
+{
+	char url[] = "http://[fe80::2]:8080/ipv6.bin";
+
+	test->http_host = "Host: [fe80::2]:8080\r\n";
+
+	/* A value that is not a decimal number fails before any request. */
+	ut_assertok(env_set("wget_timeout", "abc"));
+	ut_asserteq(-EINVAL, wget_do_request(0x2100000, url));
+	ut_asserteq(0, test->http_requests);
+
+	/* A server that takes the request and then goes quiet is given up on. */
+	ut_assertok(env_set("wget_timeout", "500"));
+	test->http_stall_count = 1;
+	test->http_stall_ms = 600;
+	ut_asserteq(-ETIMEDOUT, wget_do_request(0x2100000, url));
+	ut_asserteq(1, test->http_requests);
+
+	/* The same server answering in time is not affected. */
+	ut_assertok(wget_do_request(0x2100000, url));
+	ut_asserteq(2, test->http_requests);
+	return 0;
+}
+
+static int dm_test_lwip_ip6_wget_timeout(struct unit_test_state *uts)
+{
+	return ip6_test_run(uts, ip6_test_wget_timeout);
+}
+DM_TEST(dm_test_lwip_ip6_wget_timeout, UTF_SCAN_FDT);
 #endif

-- 
2.56.1.987.g2ec0ab4260-goog

