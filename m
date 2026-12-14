Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E02C606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 06:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zlIrFU94;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=a5+W9Zml
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82F5040BE8;
	Mon, 14 Dec 2026 06:24:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1yTejIopMcP7; Mon, 14 Dec 2026 06:24:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7114240B8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797229483;
	b=f52tRvYVaMWHFWAmbzyjEwP4y334CRJn+QsKzzE/V8/6hlB1vmL4d8VlutOrNqssn4Pa
	 4QXEvbD1KLRbDduorx02rctM02n7zcENXejK+65akMoipkZV0UDU1i66RMlLhpc2GgGlQ
	 MzVHCA0LcVmdhuwfjKvlHGA68VmrJZO2HljHdmVsEa3hb8F4tY9K2ta6N7e5WQcMw2Xjp
	 pUklBkWzEi0tS39s2Kl1CtTee7y2bPTLS6fW5mnpbCKdYt1zx08ivedKsteHxNopYFfrK
	 gyXecut9/lj5lh2+a7hpKXRIZbcmo0GgKY0iSvYbHVOoA9Uk0iQ7wF71FqqO0FBi8zQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797229483;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rO4Fh73tGKVfa2mR5QG+FhKeheJAt9xj7KE/4sAccyw=;
	b=In9DA3VkdvXfUvJsQgu2mTNcAWCMteRW0km6+uUzv2O1Z4RFvCPKew9tJnbqTCiE66EX
	 7oARqYwW7OCftdH3S9iLpEvV7f7eGGP8zhXcZHqkAqN/p75uTVusdF1ZqvLs59eHk7X0d
	 6vud+2JPJWgttIpzFKzZvkOGI5Shdo2wrMEwGhEfOqTkxa7k/XW8BtseCZKh8K9CPLpdM
	 rCImaQRwujYofwXpgfEE+lTGcVhOJ0xKYfmLEb4Od3YQHMVB00Bo7/J/MiWVhda+Gkkl6
	 thef57wz7rzcjLhY0dmdE65VxbiJgUPmPqd6e76jo9H31oRMbIR/McZqgGqhnacA71A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797229483;
	bh=rO4Fh73tGKVfa2mR5QG+FhKeheJAt9xj7KE/4sAccyw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zlIrFU94CnVavO53NP6BTTCcKz0y6jTvCUDEQ1oY+hVUEolUJ9uS3j8yVGvtMfLVr
	 rlhNGVQ7GACPaWcyy2GdtYRRD4pf4QdW6N1j5w4ohSUPfjiOFbwa7aJLjyf3HqTfI4
	 uhD344Lq8dh7EO0rcx5/p68rX/owEun5LqEYOv18ib+zT8aSFpMtVhQSLqeTtRW1Y7
	 N6J+8T34v72Kv5+7PZOehzs7n0rsHuZ2zo2LhLMNxYo0Hf7EebSwBJDBdrVhEqZAMC
	 UtHpWXwrr6f4fjD8vuTY3lP/Ofe7uAfeY28vWBSm+UK9RH4RmkfnK/Sz/8TYnwlFcy
	 NbOMpNWSoMLhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7114240B8F;
	Mon, 14 Dec 2026 06:24:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D6E5372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4E7FA60718
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FrAsFnLRRPcJ for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 06:24:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 378EA606EF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=a5+W9Zml
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com
 [IPv6:2607:f8b0:4864:20::1331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 378EA606EF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:39 +0000 (UTC)
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-3282db206d3so6945741eec.0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 22:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797229479; x=1797834279;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rO4Fh73tGKVfa2mR5QG+FhKeheJAt9xj7KE/4sAccyw=;
 b=a5+W9ZmldW0UgzwwUwsFP6XJnor/hTvEVOcluOpYKMIdFNrgThNrTqYr55U+ozRmWF
 YD/2RugdzUtR23YhrloLGS5rwJTiNEnlVrtSIWx4DxcKaEnLafN9pRLBDF2mIdfwj8My
 jmj5B4UZC3lQWEVMOiVIKAVFLndp52cH5i7Rwezv57ImVoA85Iszbzi1Gs9nQm9bRrKw
 Q7md4VHhZW4XEXsITNtK6QfqdY+2gkIF9Ui5dIyefDMPXp79iYQUzlHwxYrbUyj7Fn2q
 MqRPySBvPCjblp1zbAFuRqyT+SibTKY8luZAuJi9FlyGLjIc4HQexkJqH3eCJKm1sC1N
 uNlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229479; x=1797834279;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rO4Fh73tGKVfa2mR5QG+FhKeheJAt9xj7KE/4sAccyw=;
 b=Ws9ChdCJ/kLvsq8XUI8ng2J5kMW5LfoVgvU8p+r0OeuPLeyqoKkxOsvr0N6QokbHtQ
 6Y6uBSbudh+3VzsdxGUSrdYflecYWynsQka/jpU3dI7dMm7einsWWWq8qgzXjmLXSrq2
 VMOg09+mzMMWB5ymeTh//hjY70Y/N1DoSGld8nU4z43l7+5XWBRnH+KquJ+IwUwkZkT+
 7Wdj04getLTyEz0nXHlHdsykH68pE2GBdLA8WLH6oUKBpiY+Kgh9Ac082pzH6yEWCfqv
 AKIIt44u/ESWTqeHFnffDe4Qr/RST/0UsNxgZBenubdX6oSBzGc5qIXGTvZJOLjB5Ly5
 et9w==
X-Gm-Message-State: AB4q+uFbAON9ZELTVwWienWdHqXGng8WjRbnZJ247zWNQEo102zIeSdb
 Q9tfRHxp6O6/dkDaCuFYH3IOljNAmEmy71XLg+D6964sjylm6JZviQbQPEuXVHP659U=
X-Gm-Gg: AZFdTZezpthMn4ACIw3+zJKbsK6oYWqoqHkDuBDOJOoru+YpHs7gpIIEopJDj2fWxCe
 15QV2pD3Xsvp59HuPhpgtNZr7ykCRCPzYDHoxn69GuAoEVmQpM4VBgUW2eo7yCUD50Sj4jpNJQR
 ei4fm80RyxWFByQhQGqObUEJPkH28hx76KO9D2MnAec8C4LpVjKzxHiTRpN9t3NhRg4Xke13uJM
 JbdBlxiaNUVXLJLo/uGrgXYgXHgr8+1Zj+AGZ9sPMQx2oBjCzRwe+AqTwG6/M7KwK2hdvxNk5TD
 aRHWnPbIUlbyUHMSZGmOjygHwdestDuaaNtDfl8I3VT1EcvMUUBfaD1EGcPuMYyjuqGE/DqyMrS
 ZhLLmTdviJZuSqfX2nx/7ATHma6hqdXfBG7lAJ8wo36kJ3/IJwx3Wi7tQC57S7gBiPNw6EgtngM
 hZT5LFlhAWRzXYGSWtNi4vxYAbajuxHQIqnPB2Jl4WEApbCuIypT8vrn9CuM7dHHr11E57Vgftv
 VTsZcuUCjb6d+UUh6NREvoetmeJnxJ3Xz39je8+UEbskeq/FVios7h8X6dRCD50n67JxyVM2r5w
 V5ToYmUvke56V+lzaH7oHqJw3raiMTP+piuMHJECEI3K1wUsCnVMZE/Lp+BzoKgW9WmhbDsptQ0
 9TX0r1Llz83XmCga6NUrUW3eOUwzjlxQ=
X-Received: by 2002:a05:7300:be14:b0:386:8bd2:da2c with SMTP id
 5a478bee46e88-389fc7ffa3cmr6092131eec.2.1797229478601; 
 Sun, 13 Dec 2026 22:24:38 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:59a7:2a59:715a:3b52])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7714a03sm26680154eec.25.2026.12.13.22.24.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:24:38 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Sun, 13 Dec 2026 22:24:36 -0800
Subject: [PATCH next 1/4] net: lwip: wget: track failure errno in wget_ctx
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-lwip-wget-timeouts-v1-1-d2703271de50@wkennington.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record transfer errors directly in struct wget_ctx instead of reading
global errno after the poll loop, since global errno is not saved across
uthread yields.

Return standard negative errno values internally instead of -1: use
-ENOSPC for buffer_size and LMB overlap checks (matching stream_sink),
-EIO for streaming bytes past Content-Length so they cannot match -EPERM,
and -EIO for env_set_hex() failures (matching lwIP tftp and nfs).
Propagate negative return values from copy_block() and wget_info->sink(),
preserve negative net_lwip_poll() errors, and return -EINTR on Ctrl-C.

In httpc_result_cb(), capture altcp_tls_mbedtls's synchronous errno=EPERM
on HTTPS ERR_CLSD (and gate the cert-failure log on HTTPS), map
HTTPC_RESULT_ERR_TIMEOUT to -ETIMEDOUT and HTTPC_RESULT_ERR_MEM to
-ENOMEM, and default remaining failures to -EIO. Map httpc_get_file_host()
errors explicitly instead of collapsing all of them to -ENODEV (lwIP's own
err_to_errno() is not built with NO_SYS=1).

Add a sandbox test for the two buffer-size failures. Without this change
they return a leftover errno (-ESRCH in the test) instead of -ENOSPC.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 net/lwip/wget.c     | 69 ++++++++++++++++++++++++++++++++++++++++++++---------
 test/dm/lwip_ipv6.c | 30 +++++++++++++++++++++++
 2 files changed, 88 insertions(+), 11 deletions(-)

diff --git a/net/lwip/wget.c b/net/lwip/wget.c
index e6c2707c4c1..573ce005ebd 100644
--- a/net/lwip/wget.c
+++ b/net/lwip/wget.c
@@ -42,8 +42,10 @@ struct wget_ctx {
 	u64 content_len;
 	ulong hash_count;
 	ulong blocks;
+	int err;
 	enum done_state done;
 	bool aborted;
+	bool is_https;
 #if CONFIG_IS_ENABLED(WGET_STREAM)
 	/* why headers_done refused the body, for the message */
 	u32 bad_status;
@@ -187,7 +189,7 @@ static int copy_block(struct wget_ctx *ctx, void *src, u16_t len)
 				printf("\nwget error: ");
 				printf("trying to overwrite reserved memory\n");
 			}
-			return -1;
+			return -ENOSPC;
 		}
 	}
 
@@ -218,7 +220,7 @@ static int store_block(struct wget_ctx *ctx, void *src, u16_t len)
 		if (!wget_info->silent)
 			log_err("\nwget: the file does not fit in %llu bytes\n",
 				wget_info->buffer_size);
-		return -1;
+		return -ENOSPC;
 	}
 
 	/* data past the Content-Length is no part of the file */
@@ -226,7 +228,7 @@ static int store_block(struct wget_ctx *ctx, void *src, u16_t len)
 	    ctx->size + len > ctx->content_len) {
 		if (!wget_info->silent)
 			log_err("\nwget: the server sent more than its Content-Length\n");
-		return -1;
+		return -EIO;
 	}
 
 	if (wget_has_sink())
@@ -234,7 +236,7 @@ static int store_block(struct wget_ctx *ctx, void *src, u16_t len)
 	else
 		ret = copy_block(ctx, src, len);
 	if (ret < 0)
-		return -1;
+		return ret;
 
 	ctx->daddr += len;
 	ctx->size += len;
@@ -277,7 +279,10 @@ static err_t httpc_recv_cb(void *arg, struct altcp_pcb *pcb, struct pbuf *pbuf,
 		ctx->start_time = get_timer(0);
 
 	for (buf = pbuf; buf; buf = buf->next) {
-		if (store_block(ctx, buf->payload, buf->len) < 0) {
+		int sret = store_block(ctx, buf->payload, buf->len);
+
+		if (sret < 0) {
+			ctx->err = sret;
 			altcp_abort(pcb);
 			ret = ERR_ABRT;
 			goto out;
@@ -321,11 +326,27 @@ static void httpc_result_cb(void *arg, httpc_result_t httpc_result,
 
 	if (httpc_result != HTTPC_RESULT_OK) {
 		log_err("\nHTTP client error %d\n", httpc_result);
+		if (!ctx->err) {
+			if (IS_ENABLED(CONFIG_WGET_HTTPS) && ctx->is_https &&
+			    httpc_result == HTTPC_RESULT_ERR_CLOSED &&
+			    err == ERR_CLSD && errno == EPERM) {
+				ctx->err = -EPERM;
+				errno = 0;
+			} else if (httpc_result == HTTPC_RESULT_ERR_TIMEOUT) {
+				ctx->err = -ETIMEDOUT;
+			} else if (httpc_result == HTTPC_RESULT_ERR_MEM) {
+				ctx->err = -ENOMEM;
+			} else {
+				ctx->err = -EIO;
+			}
+		}
 		ctx->done = FAILURE;
 		return;
 	}
 	if (srv_res != 200) {
 		log_err("\nHTTP server error %d\n", srv_res);
+		if (!ctx->err)
+			ctx->err = -EIO;
 		ctx->done = FAILURE;
 		return;
 	}
@@ -358,6 +379,7 @@ static void httpc_result_cb(void *arg, httpc_result_t httpc_result,
 	    (env_set_hex("filesize", rx_content_len) ||
 	     env_set_hex("fileaddr", ctx->saved_daddr))) {
 		log_err("Could not set filesize or fileaddr\n");
+		ctx->err = -EIO;
 		ctx->done = FAILURE;
 		return;
 	}
@@ -431,6 +453,7 @@ static err_t httpc_headers_done_cb(httpc_state_t *connection, void *arg, struct
 		if (!wget_info->silent)
 			log_err("wget: %llu bytes do not fit in %llu bytes\n",
 				content_len, wget_info->buffer_size);
+		ctx->err = -ENOSPC;
 		return ERR_BUF;
 	}
 
@@ -439,6 +462,23 @@ static err_t httpc_headers_done_cb(httpc_state_t *connection, void *arg, struct
 	return ERR_OK;
 }
 
+static int httpc_err_to_errno(err_t err)
+{
+	switch (err) {
+	case ERR_MEM:
+		return -ENOMEM;
+	case ERR_ARG:
+	case ERR_VAL:
+		return -EINVAL;
+	case ERR_RTE:
+		return -EHOSTUNREACH;
+	case ERR_USE:
+		return -EADDRINUSE;
+	default:
+		return -ENODEV;
+	}
+}
+
 static int wget_handle_request(struct wget_ctx *ctx, bool is_https,
 			       struct net_lwip_ctx *net)
 {
@@ -516,24 +556,29 @@ static int wget_handle_request(struct wget_ctx *ctx, bool is_https,
 	}
 #endif
 
+	ctx->is_https = is_https;
 	conn.result_fn = httpc_result_cb;
 	conn.headers_done_fn = httpc_headers_done_cb;
 	err = httpc_get_file_host(&server, host, ctx->port, ctx->path, &conn,
 				  httpc_recv_cb, ctx, &state);
 	if (err) {
-		ret = -ENODEV;
+		ret = httpc_err_to_errno(err);
 		goto out;
 	}
 
-	errno = 0;
-
 	while (!ctx->done) {
-		if (net_lwip_poll() < 0 && !ctx->done) {
+		int poll_ret;
+
+		errno = 0;
+		poll_ret = net_lwip_poll();
+		if (poll_ret < 0 && !ctx->done) {
+			ctx->err = poll_ret;
 			ctx->aborted = true;
 			httpc_abort(state);
 			break;
 		}
 		if (!ctx->done && ctrlc()) {
+			ctx->err = -EINTR;
 			ctx->aborted = true;
 			httpc_abort(state);
 			break;
@@ -543,9 +588,10 @@ static int wget_handle_request(struct wget_ctx *ctx, bool is_https,
 	if (ctx->done == SUCCESS) {
 		ret = 0;
 	} else {
-		if (errno == EPERM && !wget_info->silent)
+		if (IS_ENABLED(CONFIG_WGET_HTTPS) && is_https &&
+		    ctx->err == -EPERM && !wget_info->silent)
 			printf("Certificate verification failed\n");
-		ret = -errno ?: -EIO;
+		ret = ctx->err ?: -EIO;
 	}
 
 out:
@@ -566,6 +612,7 @@ int wget_do_request(ulong dst_addr, char *uri)
 	ctx.daddr = dst_addr;
 	ctx.saved_daddr = dst_addr;
 	ctx.done = NOT_DONE;
+	ctx.err = 0;
 	ctx.size = 0;
 	ctx.prevsize = 0;
 	ctx.start_time = 0;
diff --git a/test/dm/lwip_ipv6.c b/test/dm/lwip_ipv6.c
index 7a48b33dac9..e5d198d58e1 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -3284,3 +3284,33 @@ static int dm_test_lwip_ip6_lifetimes(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_lwip_ip6_lifetimes, UTF_SCAN_FDT);
 #endif
+
+#if CONFIG_IS_ENABLED(WGET)
+static int ip6_test_wget_errno(struct unit_test_state *uts,
+			       struct ip6_test *test)
+{
+	struct wget_http_info info = {
+		.method = WGET_HTTP_METHOD_GET,
+		.buffer_size = 4,
+	};
+	char url[] = "http://[fe80::2]:8080/ipv6.bin";
+
+	test->http_host = "Host: [fe80::2]:8080\r\n";
+
+	/* A body that outgrows the buffer is refused while it is stored. */
+	ut_asserteq(-ENOSPC, wget_request(0x2100000, url, &info));
+	ut_asserteq(1, test->http_requests);
+
+	/* With the size check, its Content-Length is refused up front. */
+	info.check_buffer_size = true;
+	ut_asserteq(-ENOSPC, wget_request(0x2100000, url, &info));
+	ut_asserteq(2, test->http_requests);
+	return 0;
+}
+
+static int dm_test_lwip_ip6_wget_errno(struct unit_test_state *uts)
+{
+	return ip6_test_run(uts, ip6_test_wget_errno);
+}
+DM_TEST(dm_test_lwip_ip6_wget_errno, UTF_SCAN_FDT);
+#endif

-- 
2.56.1.987.g2ec0ab4260-goog

