Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EFD606A329
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 06:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ppX6aDme;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=VHvqh80Q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 526C2608C3;
	Mon, 14 Dec 2026 06:24:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UzMMIYPsYxce; Mon, 14 Dec 2026 06:24:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1D6276076B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797229493;
	b=MMEj6ZPfiGmeR9r1crMzkL1Jm5nlr4RZPgduj8+6VvN7iyD+738L3THXv/AhhX76rTzu
	 ETRSNAsb1KVVXw6thwk0hPhChl/TY+LN5HdlpzobGmMn8ZG9c/RrrwjDurO0AXJWElapT
	 06zQ4mbve+O3DEkjMwVtPUiBG1mlv9GbgqWyxVL7+AI3S3Yj+mtS81MFwIwVlsAS9NMzM
	 yWslIZOfwhK9gux36dLX5J+EvNX8j62QSFRUXNdpOoESCRb7cY034nuzS5oXg73vcy2HT
	 EATgSPRc4SrXyAZdM1X67XMCMqYrULAzqcEB66fK7ty9JMPK0eauVR3I+93Drl2fbqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797229493;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=7x+Tgq0LPlJCucsF9i+hyb7wPcF1Z9BLnGLCCvXRUek=;
	b=Tmnrf+C9wFB92NbadOAEy3mbwA30QmSrjJU4ZbnR/Er5NdQO/1XzOs60+Vd2+WWweVWi
	 HTqs9dPm7Y/Fsw3OJMtGpeL612dEkJXzl27r28QGWGsHxhIPbojiXMvl+s3lAjcwARj3t
	 XBtM4f1pVLF506yopoWroAZth4r4aOXzEILY7Xhnp2XYKj2wp2vyAe5JSKhOd31jnu2fS
	 gpOydEV8rBr5mVfOBMkB9KHpArxPABNJ6XQR/NVlnZ8aYALoHTEga+jN9dFnGgpWBdJ6P
	 2dWkyCMdix0GFXFbA4tNrqt1NP5+Ffm1vTY/v3ZiIgPzDzF6r5LFnZ2yB+gsupSQzxA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797229493;
	bh=7x+Tgq0LPlJCucsF9i+hyb7wPcF1Z9BLnGLCCvXRUek=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ppX6aDme8FG1Rx0FB/6/Y/9NQ1Oos7E5Aa6te2qnLaq1smr8TnNZjykafK+lh34Hn
	 ZxQCLz592Z3Ae2tywRtEyQhHgp5Ns6sB6QKLHDFHXgyawuQGx4uh2oqgYoMl44sq6v
	 yeu45n4Wh9xzMNW+ENuBk8DdVprmKsMghOCz74YPY0vvrMONhcxyVMI6ycbHdKyRsj
	 ATq8880puKgofRa6qjxXcEGeSTGsz9a+DCrpZIRPOmSLiAJM5VW8IRX3Nuy7EpM5S1
	 Nc/59hy7VrzvY0TXHrzDQ6CzO+2WUxMxPLOKIAbewoP/6L2OrFqN4eqsf7w6eRjK/2
	 9QKnQQ4ttf6xQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D6276076B;
	Mon, 14 Dec 2026 06:24:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 18D76105
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F28E540189
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bjeai4Sz0VhS for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 06:24:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C0D52400A1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1333; helo=mail-dy1-x1333.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=VHvqh80Q
Received: from mail-dy1-x1333.google.com (mail-dy1-x1333.google.com
 [IPv6:2607:f8b0:4864:20::1333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C0D52400A1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:42 +0000 (UTC)
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-389abda70cbso3883516eec.0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 22:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797229481; x=1797834281;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7x+Tgq0LPlJCucsF9i+hyb7wPcF1Z9BLnGLCCvXRUek=;
 b=VHvqh80QmWXRL8gWaIMdjlRsRRxhy/adxvRu5cATuAbxBHgnIDTHCfXL7brbzGSJtO
 ux63mFPPaWC/eK/Mbl9ehigLhEPsLOxhIhoRshCp4ST2mt79DQppV+bdNTEMZZXm6qKP
 mQ0hk+1S8n3O3zUZcjLVVPx5ZUBCJ7X5M0RXYGyxO1gzl0KfARz5MLYT2P6zrnbIZEM2
 JZl/UhdDzS4yoZwcvuFVZ50qSgPKxcXHjxsJJK4mruFxniuKrqY5IOh3MMfTj2IPilZZ
 G3GXgyQkZmy+NDJ576PLbpECbMe5jngj19n9hwDFVRCxHO4AsnqwahugXpfdMFUH2U57
 Z1nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229481; x=1797834281;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7x+Tgq0LPlJCucsF9i+hyb7wPcF1Z9BLnGLCCvXRUek=;
 b=jalBj5yF1xep6Xo9AVpdgHSIvaFiFnyYaDMeO10JSVoAxlrgENBIhtbDSTeBmd+vy/
 9QHjjq+NkZ8ZToBerVhLEvjlBXmMjmIRSBUvhF0DwStKVIgdFbaRI1YMc/LmNK7ZaiCK
 SRgLuYlrIhOJ6sCu2ULfSM4z7cdR56DCFH3jspUMyQaA9OBGI6LY5n6NHV5eLetYeA++
 vnG/oUh7A5TRMLhweU2BgwFYZheh3B9NUBwDD5z2GLPhqKgPz9XNiZPfnV41BPJ3RK6d
 dAKkVurpuryzlXcmgPtq72tQawlQ0OtBfBbqSZo9v6VxDPUSywgWTR6GaucKx4pCSqvJ
 vGPw==
X-Gm-Message-State: AB4q+uHZpDFW9jBaKO8LHg41CgxvHfQrIpc06kpXjzqNlaHnbtexHMzF
 aKnOhx0jHgPcFCxo46V6Yp68u3uMjN0WK4jFiB57LUJ2lt7iIg/nR2/Hpl8ZtfVvv/w=
X-Gm-Gg: AZFdTZc5pIvIu44BlTRbbgkBeEgWNdz/OUdP29KJVWdv8cuD9vo6exodrRTPGqKvtGT
 f9V6xvKz419rtcu0EUhwzUbjUqFn+23v0/B4HNJ2ZEh/D/TwIAgbH914p8wgpn5ePgECoBVCJv2
 zjKsVS4eoY/J8dna1Jm3/eguladJkJzDPVJcR2iPI6ix6oCPF0ABfx50fCYXczIdBi3BJ70Kf0M
 wg7fQc1jEfobsrT4OkN8blfydkoS6zPLb2NuZAURKRbhEtYwCcGRCSMt8ZwpNN4vCWR7S3ennFp
 y9Zk1de73+dMFtA65z8wsnZkvz09c+4O6fFx6k/Dx95oAHA//mq0uQjNKTSn/gvawEkoGVOpSpY
 qZ5yuvFUi37jK8kSrJ/LvqKoCjsSdZSKpFUZb6AWK2f9PQ++INtlpL5SxGEgLNNPoS3qZLDvFZt
 hc4UHTysvcM+5QRUSWVshC/Qy7aj8RIO6QoUStepHZWoIACn48aaEIbF8XDn9Fg7Zr7jYkTHqOU
 Qztp7A2ZDq9z1OatozU9Zx8CFBYp3ouofyhbYkRfmDPWvR1wYT2hSO7MvII/PViWzUZJmtUg0pv
 z+JCEUaRL1Ut+1gizBxSI3kBOA14MmzCjDvsE1OCAymgWMMl0eJo2SLUt3KOBk1rSAF3gq3R6s+
 jOLxRaiHXjw==
X-Received: by 2002:a05:7301:1699:b0:385:5b47:8aad with SMTP id
 5a478bee46e88-389f63cfcdemr5968632eec.19.1797229481269; 
 Sun, 13 Dec 2026 22:24:41 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:59a7:2a59:715a:3b52])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7714a03sm26680154eec.25.2026.12.13.22.24.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:24:40 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Sun, 13 Dec 2026 22:24:39 -0800
Subject: [PATCH next 4/4] net: lwip: wget: add wget_overall_timeout retry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-lwip-wget-timeouts-v1-4-d2703271de50@wkennington.com>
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

Honor an optional wget_overall_timeout environment variable giving a total
time budget in milliseconds, counted from the start of the command and
defaulting to 0 (disabled). The budget is handed to the lwIP context, so
it ends the waits for a name server, a DNS answer, and an IPv6 address or
route as well as the transfer.

Reset per-attempt ctx and wget_info fields before each retry with a 1 s
pollable backoff. Stop immediately on Ctrl-C, on a reply whose status is
not 200, 408, 429 or 5xx, on env_set_hex() failures, for streaming sinks
(wget_has_sink()), and on permanent errors (-EPERM, -EINVAL, -ENOSPC,
-ENODEV, -EADDRINUSE, -EAFNOSUPPORT, -ENOSYS, -ENAMETOOLONG).

Document wget_overall_timeout in doc/usage/cmd/wget.rst and
doc/usage/environment.rst, and add a sandbox test.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 doc/usage/cmd/wget.rst    |  12 +++++
 doc/usage/environment.rst |  10 ++++
 net/lwip/wget.c           | 101 +++++++++++++++++++++++++++++-------
 test/dm/lwip_ipv6.c       | 127 +++++++++++++++++++++++++++++++++++++++++++++-
 4 files changed, 229 insertions(+), 21 deletions(-)

diff --git a/doc/usage/cmd/wget.rst b/doc/usage/cmd/wget.rst
index e89451dc4c6..c1a450bd531 100644
--- a/doc/usage/cmd/wget.rst
+++ b/doc/usage/cmd/wget.rst
@@ -133,6 +133,18 @@ wget_timeout
     attempt. lwIP's internal HTTP client poll timeout still aborts idle
     sockets after 15 seconds.
 
+wget_overall_timeout
+    total time budget for the request, counted from the start of the
+    command. It ends the transfer and the waits before it: for a name server,
+    for a DNS answer, and for an IPv6 address or route. Bringing the
+    interface up counts toward the budget but is not cut short by it. When
+    set, transient failures retry after a 1 second backoff until the budget
+    expires. Streaming downloads (-o) still stop when the budget expires, but
+    are not retried. A reply with a status other than 200 is not retried
+    unless the status is 408, 429 or 5xx. Ctrl-C, environment update
+    failures, and permanent errors (such as invalid arguments, TLS
+    certificate failure, or insufficient space) are not retried either.
+
 
 Examples
 --------
diff --git a/doc/usage/environment.rst b/doc/usage/environment.rst
index 4ce28651205..887014ae4eb 100644
--- a/doc/usage/environment.rst
+++ b/doc/usage/environment.rst
@@ -413,6 +413,16 @@ vlan
 
     Note: This appears not to be used in U-Boot. See `README.VLAN`.
 
+wget_overall_timeout
+    Optional total time budget for lwIP wget transfers, given as an unsigned
+    32-bit decimal number of milliseconds and counted from the start of the
+    command. Unset, empty, or 0 disables the budget and retries. Otherwise
+    the budget also ends the waits for DNS and for an IPv6 address or route,
+    and transient failures retry after a 1 second backoff until it expires.
+    Streaming downloads (-o), Ctrl-C, replies with a status other than 200,
+    408, 429 or 5xx, environment update failures, and permanent errors are
+    not retried. Invalid values fail the transfer.
+
 wget_timeout
     Optional inactivity timeout for lwIP wget transfers, given as an unsigned
     32-bit decimal number of milliseconds. Unset, empty, or 0 disables it,
diff --git a/net/lwip/wget.c b/net/lwip/wget.c
index 1eea6ec3f0a..348b07a2d72 100644
--- a/net/lwip/wget.c
+++ b/net/lwip/wget.c
@@ -47,6 +47,7 @@ struct wget_ctx {
 	enum done_state done;
 	bool aborted;
 	bool is_https;
+	bool no_retry;
 #if CONFIG_IS_ENABLED(WGET_STREAM)
 	/* why headers_done refused the body, for the message */
 	u32 bad_status;
@@ -382,6 +383,7 @@ static void httpc_result_cb(void *arg, httpc_result_t httpc_result,
 	     env_set_hex("fileaddr", ctx->saved_daddr))) {
 		log_err("Could not set filesize or fileaddr\n");
 		ctx->err = -EIO;
+		ctx->no_retry = true;
 		ctx->done = FAILURE;
 		return;
 	}
@@ -614,6 +616,15 @@ static int wget_handle_request(struct wget_ctx *ctx, bool is_https,
 			httpc_abort(state);
 			break;
 		}
+		if (!ctx->done && net_lwip_expired(net)) {
+			if (!wget_info->silent)
+				log_err("\nwget overall timeout after %lu ms\n",
+					net->limit_ms);
+			ctx->err = -ETIMEDOUT;
+			ctx->aborted = true;
+			httpc_abort(state);
+			break;
+		}
 	}
 
 	if (ctx->done == SUCCESS) {
@@ -637,43 +648,95 @@ int wget_do_request(ulong dst_addr, char *uri)
 {
 	struct net_lwip_ctx net = {};
 	struct wget_ctx ctx;
-	ulong timeout_ms;
+	ulong timeout_ms, overall_ms, overall_start;
+	u32 status;
 	bool is_https;
 	int ret;
 
-	ctx.daddr = dst_addr;
-	ctx.saved_daddr = dst_addr;
-	ctx.done = NOT_DONE;
-	ctx.err = 0;
-	ctx.size = 0;
-	ctx.prevsize = 0;
-	ctx.start_time = 0;
-	ctx.last_rx = 0;
-	ctx.content_len = 0;
-	ctx.hash_count = 0;
-	ctx.blocks = 0;
-	ctx.aborted = false;
-#if CONFIG_IS_ENABLED(WGET_STREAM)
-	ctx.bad_status = 0;
-	ctx.coded = false;
-#endif
-
 	ret = parse_url(uri, ctx.server_name, &ctx.port, &ctx.path, &is_https);
 	if (ret)
 		return ret;
 	ret = wget_parse_timeout("wget_timeout", &timeout_ms);
+	if (ret)
+		return ret;
+	ret = wget_parse_timeout("wget_overall_timeout", &overall_ms);
 	if (ret)
 		return ret;
 
+	overall_start = get_timer(0);
 	ret = net_lwip_start(&net, NET_LWIP_ADDR_ENV_STRICT);
 	if (ret)
 		return ret;
+	/* Waits for DNS and for an address or route end with the budget too. */
+	net.limit_start = overall_start;
+	net.limit_ms = overall_ms;
 
 	if (!wget_info)
 		wget_info = &default_wget_info;
 
-	ret = wget_handle_request(&ctx, is_https, &net, timeout_ms);
+	for (;;) {
+		ulong wait_start;
+		bool final_status;
+
+		ctx.daddr = dst_addr;
+		ctx.saved_daddr = dst_addr;
+		ctx.done = NOT_DONE;
+		ctx.err = 0;
+		ctx.size = 0;
+		ctx.prevsize = 0;
+		ctx.start_time = 0;
+		ctx.last_rx = 0;
+		ctx.content_len = 0;
+		ctx.hash_count = 0;
+		ctx.blocks = 0;
+		ctx.aborted = false;
+		ctx.no_retry = false;
+#if CONFIG_IS_ENABLED(WGET_STREAM)
+		ctx.bad_status = 0;
+		ctx.coded = false;
+#endif
+		wget_info->status_code = 0;
+		wget_info->file_size = 0;
+		wget_info->hdr_cont_len = 0;
+		if (wget_info->headers)
+			wget_info->headers[0] = '\0';
+
+		ret = wget_handle_request(&ctx, is_https, &net, timeout_ms);
+		/*
+		 * A reply other than 200 is the server's answer. Asking again
+		 * only helps when the status says the server was busy.
+		 */
+		status = wget_info->status_code;
+		final_status = status && status != 200 && status != 408 &&
+			       status != 429 && status < 500;
+		if (!ret || !overall_ms || ctx.no_retry || wget_has_sink() ||
+		    final_status || ret == -EINTR || ret == -EPERM ||
+		    ret == -EINVAL || ret == -ENOSPC || ret == -ENODEV ||
+		    ret == -EADDRINUSE || ret == -EAFNOSUPPORT ||
+		    ret == -ENOSYS || ret == -ENAMETOOLONG ||
+		    net_lwip_expired(&net))
+			break;
 
+		if (!wget_info->silent)
+			printf("wget failed (%d), retrying (elapsed %lu ms)...\n",
+			       ret, get_timer(overall_start));
+		wait_start = get_timer(0);
+		while (get_timer(wait_start) < 1000 && !net_lwip_expired(&net)) {
+			int poll_ret;
+
+			if (ctrlc()) {
+				ret = -EINTR;
+				goto out;
+			}
+			poll_ret = net_lwip_poll();
+			if (poll_ret < 0) {
+				ret = poll_ret;
+				goto out;
+			}
+		}
+	}
+
+out:
 	net_lwip_stop(&net);
 
 	return ret;
diff --git a/test/dm/lwip_ipv6.c b/test/dm/lwip_ipv6.c
index b008de027cb..ddaaae1421c 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -89,6 +89,7 @@ struct ip6_test {
 	bool console_no_reply;
 	const char *http_host;
 	const char *http_target;
+	const char *http_status_first;
 	unsigned int http_stall_count;
 	ulong http_stall_ms;
 	u32 http_req_ack;
@@ -632,7 +633,8 @@ static int ip6_test_http_reply(struct udevice *dev, struct ip6_hdr *ip)
 				       "Connection: close\r\n\r\nipv6-http";
 	static const char empty[] = "HTTP/1.1 200 OK\r\nContent-Length: 0\r\n"
 				    "Connection: close\r\n\r\n";
-	u8 *tcp = (void *)(ip + 1), packet[20 + sizeof(response)] = {};
+	char status_reply[128];
+	u8 *tcp = (void *)(ip + 1), packet[20 + sizeof(status_reply)] = {};
 	ip6_addr_t src, dst;
 	unsigned int header = (tcp[12] >> 4) * 4, len = IP6H_PLEN(ip), size = 20;
 	u32 seq = get_unaligned_be32(tcp + 4);
@@ -666,6 +668,16 @@ static int ip6_test_http_reply(struct udevice *dev, struct ip6_hdr *ip)
 			put_unaligned_be32(test->http_req_ack, packet + 8);
 			packet[13] = 0x10;
 			timer_test_add_offset(test->http_stall_ms);
+		} else if (test->http_status_first && test->http_requests == 1) {
+			reply_len = snprintf(status_reply, sizeof(status_reply),
+					     "HTTP/1.1 %s\r\nContent-Length: 0\r\n"
+					     "Connection: close\r\n\r\n",
+					     test->http_status_first);
+			put_unaligned_be32(1001, packet + 4);
+			put_unaligned_be32(test->http_req_ack, packet + 8);
+			packet[13] = 0x19;
+			memcpy(packet + 20, status_reply, reply_len);
+			size += reply_len;
 		} else {
 			reply = test->empty_http ? empty : response;
 			reply_len = strlen(reply);
@@ -1229,7 +1241,7 @@ static int ip6_test_run(struct unit_test_state *uts,
 		"autoload", "autostart", "bootfile", "pxe_configfile", "tftpdstp",
 		"ncip", "ncip6", "ncinport", "ncoutport", "ntpserverip",
 		"tftpsrcp", "tftpblocksize", "tftpwindowsize", "tftptimeout",
-		"tftptimeoutcountmax", "wget_timeout",
+		"tftptimeoutcountmax", "wget_timeout", "wget_overall_timeout",
 	};
 	struct ip6_test test = {};
 #if CONFIG_IS_ENABLED(WGET)
@@ -1267,6 +1279,7 @@ static int ip6_test_run(struct unit_test_state *uts,
 	env_set("tftptimeout", NULL);
 	env_set("tftptimeoutcountmax", NULL);
 	env_set("wget_timeout", NULL);
+	env_set("wget_overall_timeout", NULL);
 	sandbox_eth_set_priv(0, &test);
 	sandbox_eth_set_tx_handler(0, ip6_test_tx);
 	ctrlc_state = disable_ctrlc(0);
@@ -3365,6 +3378,116 @@ static int dm_test_lwip_ip6_wget_timeout(struct unit_test_state *uts)
 	return ip6_test_run(uts, ip6_test_wget_timeout);
 }
 DM_TEST(dm_test_lwip_ip6_wget_timeout, UTF_SCAN_FDT);
+
+static int ip6_test_dummy_sink(void *priv, const void *buf, size_t len)
+{
+	return 0;
+}
+
+static int ip6_test_wget_overall_timeout(struct unit_test_state *uts,
+					 struct ip6_test *test)
+{
+	static const char *const retry_codes[] = {
+		"503 Service Unavailable",
+		"408 Request Timeout",
+		"429 Too Many Requests",
+	};
+	static const char *const final_codes[] = {
+		"204 No Content",
+		"301 Moved Permanently",
+		"404 Not Found",
+	};
+	struct wget_http_info info;
+	char url[] = "http://[fe80::2]:8080/ipv6.bin";
+	char name_url[] = "http://slow.test:8080/ipv6.bin";
+	unsigned int i;
+	ulong start;
+
+	test->http_host = "Host: [fe80::2]:8080\r\n";
+
+	/* A value that is not a decimal number fails before any request. */
+	ut_assertok(env_set("wget_overall_timeout", "12x"));
+	ut_asserteq(-EINVAL, wget_do_request(0x2100000, url));
+	ut_asserteq(0, test->http_requests);
+
+	/* One stalled attempt is retried within the budget. */
+	ut_assertok(env_set("wget_timeout", "500"));
+	ut_assertok(env_set("wget_overall_timeout", "15000"));
+	test->http_stall_count = 1;
+	test->http_stall_ms = 600;
+	ut_assertok(wget_do_request(0x2100000, url));
+	ut_asserteq(2, test->http_requests);
+
+	/* A server that keeps stalling uses up the budget. */
+	test->http_requests = 0;
+	test->http_stall_count = 5;
+	test->http_stall_ms = 12000;
+	ut_assertok(env_set("wget_overall_timeout", "10000"));
+	ut_asserteq(-ETIMEDOUT, wget_do_request(0x2100000, url));
+	ut_asserteq(1, test->http_requests);
+	test->http_stall_count = 0;
+	ut_assertok(env_set("wget_timeout", NULL));
+
+	/* A status that says the server was busy is worth a second attempt. */
+	ut_assertok(env_set("wget_overall_timeout", "15000"));
+	for (i = 0; i < ARRAY_SIZE(retry_codes); i++) {
+		test->http_requests = 0;
+		test->http_status_first = retry_codes[i];
+		ut_assertok(wget_do_request(0x2100000, url));
+		ut_asserteq(2, test->http_requests);
+	}
+
+	/* Any other status is the server's answer and is not asked for again. */
+	for (i = 0; i < ARRAY_SIZE(final_codes); i++) {
+		test->http_requests = 0;
+		test->http_status_first = final_codes[i];
+		ut_assert(wget_do_request(0x2100000, url));
+		ut_asserteq(1, test->http_requests);
+	}
+	test->http_status_first = NULL;
+
+	/* A file that does not fit is not retried. */
+	test->http_requests = 0;
+	info = (struct wget_http_info) {
+		.method = WGET_HTTP_METHOD_GET,
+		.buffer_size = 4,
+	};
+	ut_asserteq(-ENOSPC, wget_request(0x2100000, url, &info));
+	ut_asserteq(1, test->http_requests);
+
+	/* Part of a failed download may already be written, so no retry. */
+	if (CONFIG_IS_ENABLED(WGET_STREAM)) {
+		test->http_requests = 0;
+		test->http_status_first = "503 Service Unavailable";
+		info = (struct wget_http_info) {
+			.method = WGET_HTTP_METHOD_GET,
+			.sink = ip6_test_dummy_sink,
+		};
+		ut_assert(wget_request(0x2100000, url, &info));
+		ut_asserteq(1, test->http_requests);
+		test->http_status_first = NULL;
+	}
+
+	/* A name server that never answers costs the budget, not 10 s more. */
+	if (CONFIG_IS_ENABLED(DNS)) {
+		wget_info = &default_wget_info;
+		test->http_requests = 0;
+		test->dns_silent = true;
+		ut_assertok(env_set("dnsip6", "fe80::2"));
+		ut_assertok(env_set("wget_overall_timeout", "2000"));
+		start = get_timer(0);
+		ut_asserteq(-ETIMEDOUT, wget_do_request(0x2100000, name_url));
+		ut_assert(get_timer(start) < 6000);
+		ut_asserteq(0, test->http_requests);
+	}
+	return 0;
+}
+
+static int dm_test_lwip_ip6_wget_overall_timeout(struct unit_test_state *uts)
+{
+	return ip6_test_run(uts, ip6_test_wget_overall_timeout);
+}
+DM_TEST(dm_test_lwip_ip6_wget_overall_timeout, UTF_SCAN_FDT);
 #endif
 
 static int ip6_test_limit(struct unit_test_state *uts, struct ip6_test *test)

-- 
2.56.1.987.g2ec0ab4260-goog

