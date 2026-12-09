Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94677606A32A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mIaH+F1v;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ils/QuGa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4129840CD9;
	Wed,  9 Dec 2026 20:23:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0-ijItO3wVRt; Wed,  9 Dec 2026 20:23:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8011E40CD0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847812;
	b=ERKHO+9ZrVFcr++UaPLXenvpnJQH201DaIfnHDCA/UFrbxwDL3U4WHonFWMkn8WjtLHa
	 AAQjmEF407D4tye+X/qCPc+fYYfJwpHe8oXC1sZehihS/P5B2kyRJjGBQdJMzz5RYSScl
	 qM3suXxduzVt1JA4ytu6lMy7W8fglb/tpJL+kv+xjm0rv3K7HuMnz861rezrSRGtWUia+
	 KpQvrNfckFvd5lAqSLP8VATWiDhIInEgcAc2/ChH5SsMe9AH5Xhxk3AFhjbeh0hj8WW1P
	 CAfCBVUeZmVOLx+4r3vnc8UhPPPK62RvQpWBUbUVoPDxHXrLMh/86fEhzC1+1UQ2qXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847812;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=R8nX8s3tQKrofwUZt4ZtdLzUmcopFpnZUUdYNCRDXcs=;
	b=JSiapSTHqaQzqAwjlyD5ow7Y3BvD0p+hqFN5KT6H5qeOWwNFsIob0kb98W1lxRnK1YEd
	 W3CW+s27Nnwh5FZNZa+XmsBPEuE7LNUDygiUsS7E2JpVdtBJwxEolkZHC+t6U/0d0AOVN
	 3L3upH6zNovu0jd4E8V05D1fThPpGx2WmtH0kyw80Mn2hDhMoGv3P58oPvSDwHu/fusOh
	 7THYMYY2siIxlXoWc5J9MnyJIKVUPZwFz1OHrilsonYTD+jAqQFhxfTk7z4EM3A6aES7S
	 w78EtfQG1gORgazWkwwRcskO+ARaWSTsSF17g68MbkasBeC63lnHmPqJaDxvi60ub2g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847812;
	bh=R8nX8s3tQKrofwUZt4ZtdLzUmcopFpnZUUdYNCRDXcs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mIaH+F1vtXBV7BEvql7Njd2pviL5DewO0SowFG/Z9WaPKUzqZUuGZHzG+igBl3qRG
	 0psNZgvkL9CJOAuJ0kbIsRSuBNn1XpMtX/ZmIJtf9oABkRxAXN+uF5bd7ElpBDwY7X
	 TslJb1KSvv25f50Bn6JNlNAf0vNeWu0tPR/I4diuV1b8IN5DC1CmIyaY2t8NlqHSKr
	 k635FEtqQyG+q3DPcXV4BGAjKVoe4wXZ7LnzUFz9Rh67Rs9z4ZYGxanWLgbYjDhofC
	 3OcgL1zxqWuY1OBikqxOqjYVdgPJ3tmdvki/KYdgsS/jJQbvZsLYcM11BPUCgz1jl4
	 qqF/JEhrVareg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8011E40CD0;
	Wed,  9 Dec 2026 20:23:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7CFE147A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6310340112
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TiqUWnkSGbpk for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 62621400F3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=ils/QuGa
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 62621400F3
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:26 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so937273f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847804; x=1797452604;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R8nX8s3tQKrofwUZt4ZtdLzUmcopFpnZUUdYNCRDXcs=;
 b=ils/QuGaQJQGkZaYAg6m9wE0hTjdBJPoQaGmFyjnCMXEVXpVOSV875Z8KclzvShVdi
 PTXn6u27I8IktGcUovIRgHJJjstrET8sQsjutEVwLPGZoDEULJIBQV8MfVCC27LjIWHU
 ZT37TVjCA0Rdrjc4NGgcVWsDLZ96UICe8Oo8tFfObGj7kDk4xA7+bbAgVZz0f+nRtopc
 HRQnL3t1cefpPauIjyHN5mDjrQ6Yaf46Dm6Q+joF6jA24KETtnS87MA7HcEOc/aZjNgE
 Sv/23KgyhZR1HG+jmbk/T+4OCdMcpMMcZYs6rtsia4q8AbGV9k8fOm7UHICtMX/0D1uR
 30vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847804; x=1797452604;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R8nX8s3tQKrofwUZt4ZtdLzUmcopFpnZUUdYNCRDXcs=;
 b=pLVEU7RgDpH5/2RJMEaDGKJ8UFrCUV/iKxPVieEbF2CHNOyr1JXVZ9JogPiJqiYSI+
 qP4luMsMW9EQ95AuQRHVYTAMzqz5Z+5W5VoYtbcwn/dTtvSGLTjGFTZbJfOOkFTChxK4
 bBB+NwzKWmR1SnsOKNRYivR9vzk3eKsEzDuf90GAK4JszOzxCCP0ZKHyD/9c9dAF1Adm
 eAF10e1jilNYnctbjT2A/f7ZcqEPTl0Ai7rVS+6TVzsMXsMu6+9sa0gGaF2VnJM9YRKB
 Ur5yJ91BP+qjwdqmQ4iNAb9hAaikzKkqI1AHvyHyKFDHv2IqmosXuaZwXQbNbuby3HKh
 zjhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHvT6/ezgEy7+4Y4R48d3Ui1KR7k4PwVxPLkvtWj8tmxv2F75iHLZw7+0zoMiAdvaDRHpNPikc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFYdHB22sKgE74MQGUyMLZzjy0Z+u5tjpX5aHTqjzYH/X/uw9ZF
 U1EUY31pd0NQWT7pSZZkDmfD6uj1+gn+tHpkFmgpggIAC0YBrFtyfzG616o7r1OmReEP57geYJ/
 x+59fOT0uYw==
X-Gm-Gg: AZFdTZfGRLHEMmmi9MXNxX3d0unghmLcZ0rb0rJIN2/H56TsnsTV/ZLRG/v0MuR0EG1
 PUN3DYUNCso9BnPDTAgDzYJWTfq2+XCw9SopsSh1OxekS2QM5lonUUBcEoC5yY0aspgWf/F5rUb
 69RY0iiRIEgjKRK2lVNzIhdmOQWopvDIR6+5hWeDexoomlYFoy6PkYWW4l9LrI15O9DeGf7umpk
 iDhB4gQNSPwLlaa02Vp4tU5S22uZdxuL7P9CmyPz4BfC5Vc8QEj3Ggk/9wAHuJovV2blYnCZ49/
 5AeLTZqBNkQI4QsikMPQ2fMQ1wp6u8v+F0ps4X/uPS2VszKx+0e2YXNHc3v1ZvZmL6LqOIGKY42
 4PXiNoWp1ebqV0J20h3AaeOJAx9sBQwqnywioCtM/iozgMbAzgGTb3CClh4u3B6fCBVYzDKjrIB
 KL/S4FdENIgEB9HtsCeQtqexk9mpK1abH6gUx0n0qNgiIy3TByJytmclYq/A4uAjiaG2xDuxHA5
 rkRjtMb739fxOrpv3K5RkMBrTp3o1ONrU+jDI94ufkBxTW74YD7qghFPuxlXgyDRJLsUTVH951V
 cFuE3SW+or+jwLjZODZWSdohw/JQacdfdBNZf/HV3ByYcN5HNqnC+v5w/Rd5xEINC9vOmPxusCb
 GNA==
X-Received: by 2002:a05:6000:2909:b0:4d1:41c0:23ad with SMTP id
 ffacd0b85a97d-4e0466ffd68mr6798553f8f.24.1796847804277; 
 Wed, 09 Dec 2026 12:23:24 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:23 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Date: Wed, 09 Dec 2026 20:23:10 +0000
Subject: [PATCH v3 02/11] clk: make clk_get_parent_rate() return signed
 long
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-casey-ccf-clk-prep-v3-2-ed8c4cf6fe1f@linaro.org>
References: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
In-Reply-To: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
To: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, u-boot-amlogic@groups.io, 
 u-boot-qcom@groups.io
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=YxgdLVAuN/2W1alsBrtSv7/NfHkFdNYQI5uNDwQRrGU=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi3BB8e3LZCXaya96ONGyUT0683NP4op6VHD
 ACek5zYuuaJAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4txsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLanIQ//agwVI15nqHssltNSvYj9gDVz9dCxrIw
 jpTqLVZLugtdHsqiWgY3tEJDVLK4GUNmsYmRr2JHdhZ9IGf8TSlTq7gQa2eqzp1MsxYpA8i5n/A
 mlv6bUdQEJ/++SzdLm+tMdc9LFvk+cJIAM9ZcpT6X0H0lMNYyn2cNt8o5EUZbS/A0Jwpr6CL9oF
 Emaef5+MCgJq2cfXRw7DHFtTBJIm8nUA6/YXrA6A45M5385o/CmTgfirm5nBa5gkIkdSfMhcawF
 GHmq2qEzFq87LZvJn+U4zzPGWPHtW0PWDs7Nk7WUWrqcB3DJGVpwLfmh7TPDkprn8Hdquao16Y9
 FuhDbwO6fJQ0wFUKxXogOOrurFvd66Fwl+qkEulT0pSTr9Q8gkwHYXNhZ6QJynRhPuA8iM8rcOx
 1rZtKJ/aIujPHKAcQi4QTQrC1Xa/Hb5f4xv9lGs0dJlxJqNpU2IHdFMRGG26vcgh3vcovnUPYeC
 TninGrpC9fPkzZJFuCa0VlcFbISSOGa+OAZKC+9ipQztQ1cbOHBfI9LQcVL4uc6cbMHlyy/vmF9
 nMm28vE1zgaZlysdIwcAW3xSgpqfbNho5OP+umNzIIF36RzohLwhhdLvjbiEg0xm2UodczsRHZ2
 G5WsAnPXjVezfHI0VnU1btYM6YMdUQo8u3CYmFuuKXxeuVdIROR8=
X-Developer-Key: i=casey.connolly@linaro.org; a=openpgp;
 fpr=83B24DA7FE145076BC38BB250CD904EB673A7C47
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

This function can return negative errno values, update its prototype
(and the !CONFIG_CLK stub) to reflect this. Callers that store the
result in an unsigned type keep their existing behaviour, this just
makes it possible for callers to check for errors and matches the
documented API.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 drivers/clk/clk-uclass.c | 2 +-
 include/clk.h            | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index de1da64e2ca2..2562beb3f502 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -523,9 +523,9 @@ struct clk *clk_get_parent(struct clk *clk)
 
 	return pclk;
 }
 
-ulong clk_get_parent_rate(struct clk *clk)
+long clk_get_parent_rate(struct clk *clk)
 {
 	const struct clk_ops *ops;
 	struct clk *pclk;
 
diff --git a/include/clk.h b/include/clk.h
index 85283449a729..683865ba9d1b 100644
--- a/include/clk.h
+++ b/include/clk.h
@@ -468,9 +468,9 @@ struct clk *clk_get_parent(struct clk *clk);
  *		clk_request/get_by_*().
  *
  * Return: clock rate in Hz, or -ve error code.
  */
-ulong clk_get_parent_rate(struct clk *clk);
+long clk_get_parent_rate(struct clk *clk);
 
 /**
  * clk_round_rate() - Adjust a rate to the exact rate a clock can provide
  * @clk: A clock struct that was previously successfully requested by
@@ -606,9 +606,9 @@ static inline struct clk *clk_get_parent(struct clk *clk)
 {
 	return ERR_PTR(-ENOSYS);
 }
 
-static inline ulong clk_get_parent_rate(struct clk *clk)
+static inline long clk_get_parent_rate(struct clk *clk)
 {
 	return -ENOSYS;
 }
 

-- 
2.56.1

