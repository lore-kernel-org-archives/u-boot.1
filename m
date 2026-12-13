Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFF2606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 04:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=k3xDhEj1;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=u2Bepwqi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D1D44067D;
	Sun, 13 Dec 2026 04:12:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fwyl3FUN6Yi9; Sun, 13 Dec 2026 04:12:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B067E4068B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797135176;
	b=ckBxhV2mY3s84y+LVmD/ZKuybhNOD4B5o8kw/a6Gn8ZRZcak/vR7RHim3UCtNVXQS45s
	 hV6tevVhYYUatwmLLrWq7xiTPuexIXYshLYvO2K93dZ0bCqukwlYEF9wzIjoon6+V0Bs4
	 J7ljblG4PEMTcc6LDTdtqjK/W8NHfPguTW0dSaMGOCFX61iJZVf3QkznstVvNl/kXmOkg
	 57H+EhpI1BvzcQTCDqPkwJWnfNNpvzLVdXR6WAE5IesbjX0+SOqpTzmKuRTRhujvXCHaw
	 Zi/iNZUq3eM4F6MYeZ5APX48tvkE27V3EZxmtEAj99PTHE7uADgHzAxFGoNPhkiqedQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797135176;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rmbwzA+hjtYNwoj1MMwAwB4TbzWjrMD/TVl3t1amYzw=;
	b=AHikhN4Lb724SCjcPLpZ+QNHofdIrN5AeIk6j/Lx3QXRguL3hvqh8KuIFFL64yjMLvZc
	 E0taFIegwbT3Av3i3z8Aqi5BgFFd8T2yDVQUJCrIZKDOqROSIAD1VD3C1GvPqMxZ0FNWr
	 u6TA9JmjudFmUuXOvTpX824JsOFB5EAYJLUyFcVzWYMkkggKsGZtEHy9S8JaM4PjpjOQ+
	 Heml+4OPU75NZrT8jh7/YTVe7YtlnBXBc1Ew6QrRaWMaMtEXw65r7Ind58ZN079fDjENW
	 kgRadbKEVaHWCzf9LtipptIMSL793R8I8NCe93XlrTgR+uLwA5DKzsdB0wEDhGF5grQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797135176;
	bh=rmbwzA+hjtYNwoj1MMwAwB4TbzWjrMD/TVl3t1amYzw=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=k3xDhEj1JVQ54m+/SIwutXWtoQrPpIE3IgEY+1+bkV6kCgTFxzTURfcUVB/BkxY44
	 JkVdA+3WfoO8swwN+5egQa9nBbORAkZIGxGbHglpfpOMHOHw5gnGf3DaLApQwbfFRq
	 KeElbvkFFuHSX8apJGXKPOA2F5cqYsb0Yh7Zclh5hH/wc+vctvv+ekOEeUDNGX3fnU
	 SBedhzVK4gGvpWd4fZQD5/mCtu7jjB7xxeg4Z/7+vZpTXx0BnszIfZz/6CTj1XxlUq
	 svKsvEu/FcS+2tZAP3tM3GENq4nhJQIWm6tcNfgbrjLk1TdyMhhQjNuTmbIzVH5Kvp
	 p11i0Z6zkKQXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B067E4068B;
	Sun, 13 Dec 2026 04:12:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AB7072DF
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:12:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 913BA400A1
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:12:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 598SjKutrCcI for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 00:12:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C8ECD40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=u2Bepwqi
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com
 [IPv6:2607:f8b0:4864:20::132f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C8ECD40082
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:12:46 +0000 (UTC)
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-3866a784546so2781565eec.0
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 16:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797120765; x=1797725565;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rmbwzA+hjtYNwoj1MMwAwB4TbzWjrMD/TVl3t1amYzw=;
 b=u2BepwqipgcFz8mtbZxx6Z6V8p2KJEwXm1Ilfknn7xyi2vIzCsP+QcFLjTZRSQDVZ7
 LEZdkQNx2kL9hYNoCn+sFrqYTUcMr3tWkf491lrRgcmotisC3LkcFBzWhQbE7Eu2t0kV
 ZDINUIhUF/RQ0DcoWfkwVURzQs/aIYTrUIuh7mlm6Gjw/pGns2emfucwtKvTIiSVJeoX
 ykIwPVtMel31i4JvS4Uni8/mhFfFBIbkLvluG/nZ24jU4L3IpZ34c4/uUHQwv5EjknCf
 /WNG1v1Xbilw1Wc7I/fO+H0n1olsgcb/GCXFFbkVFToc4DWR/4omTlX9s5B5uqOYJK2r
 InWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797120765; x=1797725565;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rmbwzA+hjtYNwoj1MMwAwB4TbzWjrMD/TVl3t1amYzw=;
 b=vyum2LknaMK4l0uM/pKQMPmqttP0dJ69ZNQroo9mykP2srOGiV/Dn0G4Qz5+QyxKWV
 7ecfWPQ4mymPYTS1txd0CKzvGYzKq9CV85VFwJe02JxuofMepIYFqNGnlHgMz7omtc2b
 A4UqpiN1UkEGWWo3um5qFA9F4wIZZQsP6xKL3tJKx6Ij/cqe/1P/diuM9tRPHABSlpVF
 4WJaWOgbDDaQ6kLbNgkB6zHcFCz27AyHPDeVjrfWsz/fa4+x0Xqy0zttH8jfQynXcDi4
 3XQ7b8KLSyk5e8rbulXratTDEE+D+tGgF75bM5A8ANaOV4YMnaa1mq7faIKsJ9MsQS65
 xKBw==
X-Gm-Message-State: AB4q+uGX+waEHOFaGDwGIo4yVzXbnkxF8vmpKy9NeTkEZ3hZ0/r3+9sa
 GumMN/A0N5fJu1p6idCwRvV4gQg6m4xibqmEzqv3ySwd6PIlwpcdKreb0+ypVXHhIk4=
X-Gm-Gg: AZFdTZe3UQ5b0bi83uCZXNbkMp04qDWWSq/8VmG9l1y6i23LG2nbpVl3RUgGq6j5jMn
 rxV5dI+KHYiejFvw3vS/GAeJ+r/FWgcxaVO/aU7LP5ImBsCO93Sw1c5GqeApo2uxCe44EMYZUvo
 epXAAZes+Fbid2eCIPglClA1tn7b2IeeFKcKhJAe3/YG00Nne1+RYf7TyyLbl7HiNkOqUq6/Ocr
 ikWl9WEQ4mTuRyjf5rL14/D412RcLApcbG8cayUqmh4CUcUgRNPiEmLZrbnNW/pczzXf8towCSe
 SCUyrabIPKiyd1CRniJ4lSvMLGfo6io9tCLM49NwL+jkvjnvfuVfPBdnIEMDOFxX+e9XAUuLWbN
 J3k8sr3qP7eDs0LJHbH9VnHk7xSdZv5XpoSfIixAG3tmshf+BsCmzrd9Wutf8d8dYimyrGZZVcq
 e3r0nCXx0LzF2DHcVQYTaGDtH5HDD6A3dAPEY74o41hJXREeUziZS+5HtOXgH3T2PIsrAqqp+5S
 fsAa+DbqvmOoBvCcr/y1BGhGiGG4v2oQ4DV1KAJWaAS/SOIRXnwx10c3m6fAmIIxbMAsYKhM1D2
 PydomRIZxraiONzkpAvKFHS4PhcTwi3+0chZ5IHxUsyVu+L1PcUfi/bzDywX6VrA1dRtEn9H/o4
 7rPe+SujzuA==
X-Received: by 2002:a05:7300:d509:b0:385:8aea:11bf with SMTP id
 5a478bee46e88-389f640a1ecmr3331140eec.41.1797120765150; 
 Sat, 12 Dec 2026 16:12:45 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:7d3f:6ead:9ae3:7cf1])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76abdf4sm21568565eec.14.2026.12.12.16.12.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 16:12:44 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Sat, 12 Dec 2026 16:12:44 -0800
Subject: [PATCH next] net: lwip: wget: fix 0-byte summary and rate math
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-lwip-wget-zero-byte-v1-1-ddd199f97c73@wkennington.com>
X-B4-Tracking: v=1; b=H4sIAPviHWsC/x3MQQqDMBBG4avIrDtgRpKKV5Eu1P7qQImSBLUV7
 27o8lu8d1JEUERqipMCNo26+AzzKGiYOz+B9Z1NUoozYoQ/u668T0j8Q1i4/yZw756VdLaqbVl
 TLteAUY//tSWPI9Hrum77sG7UawAAAA==
X-Change-ID: 20261212-lwip-wget-zero-byte-b6732a538508
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>, 
 Igor Velkov <iav@iav.lv>, David Lechner <dlechner@baylibre.com>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.14.3
X-Mailman-Approved-At: Sun, 13 Dec 2026 04:12:52 +0000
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

A 0-byte HTTP reply never triggers httpc_recv_cb(), leaving start_time at
0 and causing httpc_result_cb() to print total boot uptime and pad the
progress bar to 49 hash marks. Skip padding when content_len is 0, default
elapsed to 1 ms when start_time is unset, and switch div_u64() to
div64_u64() so a 64-bit elapsed divisor is not truncated.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 net/lwip/wget.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/lwip/wget.c b/net/lwip/wget.c
index e6c2707c4c1..d101cb615b0 100644
--- a/net/lwip/wget.c
+++ b/net/lwip/wget.c
@@ -331,7 +331,7 @@ static void httpc_result_cb(void *arg, httpc_result_t httpc_result,
 	}
 
 	/* Print hash marks for the last packet received */
-	if (!wget_info->silent &&
+	if (!wget_info->silent && ctx->content_len &&
 	    ctx->content_len != HTTPC_CONTENT_LEN_INVALID) {
 		while (ctx->hash_count < 49) {
 			putc('#');
@@ -339,13 +339,13 @@ static void httpc_result_cb(void *arg, httpc_result_t httpc_result,
 		}
 	}
 
-	elapsed = get_timer(ctx->start_time);
+	elapsed = ctx->start_time ? get_timer(ctx->start_time) : 1;
 	if (!elapsed)
 		elapsed = 1;
 	if (!wget_info->silent) {
 		printf("\n%llu bytes transferred in %lu ms (", rx_content_len,
 		       elapsed);
-		print_size(div_u64(rx_content_len, elapsed) * 1000, "/s)\n");
+		print_size(div64_u64(rx_content_len, elapsed) * 1000, "/s)\n");
 		printf("Bytes transferred = %llu (%llx hex)\n", ctx->size,
 		       ctx->size);
 	}

---
base-commit: e6b2e81e44a2945881c2f7982f9fdc49c4b796e0
change-id: 20261212-lwip-wget-zero-byte-b6732a538508

Thanks,
-- 
William A. Kennington III <william@wkennington.com>

