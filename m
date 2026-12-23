Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD5F606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 11:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vvcOeavN;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Eld6MwCU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 88EEA40689;
	Wed, 23 Dec 2026 11:53:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WE_hjtRr86z9; Wed, 23 Dec 2026 11:53:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D3D284060F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798026809;
	b=ZzO53ocIuKqc2WXPAdCOL3T5LJjIPzqXZYwfW2W3Jm8LOeG8lsa05v8y+mhh8TGuNpRE
	 kChmCdssDZ2KFKyP4s3dlQos+dw5xKRQ3uhYlvdUey6Hof7AnRgb23rFloRlnoVLnm6Pc
	 wGD5hVboUGgxsNWSBpkVPKgzG8Swl+qG14r9k7XST9O8TmhXzXTai4TldU1NTXT6dwfSi
	 ap9JqftMW89Fs0lTK0sRV2aW1lYuOo2B5BUj8F+Mj8Ds4Fpmwp1TnPLlzSJPVtIHyLZET
	 f3QQA20TmicaPLsAIIjS6cTSj/j7moXyEvzOy6PANAXtVR4JeGieU3RUNpkGtJs2hFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798026809;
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
	bh=s4U4EB6QlOP8hy/kcTgMc+gSXnHZ+7uUp3gcJuURSSM=;
	b=eYbM95JSWznosFSLqdXYJ7yIGW/r3mlDO6S3cjwOJfkn3xrF3OxecSgBe7ZvtnL+VpmT
	 4+bdp670D7vjKTjd+mGmTHSuhNNOjGKtzp0cOBPuAxg9ZinFVZD9w1Gq41ZhuyYAlGMHW
	 OEtv9a+gHwvMZGWuPKzcwp251j3/j4+riw4ItXsOUAvrTa27KovCCcT1LiRoF/bYtCF4d
	 L9o5EpeME34Ep/NUztvZJwhKMVLcJhbgK32gN4ir55T8eNCOJjkliAHcLl2cu/XL2L2U0
	 LSk9tAqVXkR1r18xBiGEZxlriyfig6AfniZ8DCJyfv2kkA51Ux5KD4xCb5kkV6eu/lg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798026808;
	bh=s4U4EB6QlOP8hy/kcTgMc+gSXnHZ+7uUp3gcJuURSSM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vvcOeavNpUTS8C/njnbrxP960APekoVkwnGD4GqlaAJRebbdtEhMj7a/UqlUAGjHE
	 jRd3+H06NcLVPy2p91366jmCxrPQLHf0oo6+luigO0tTuxbVhoewmhtO3xC01Cw31V
	 pXK7nbDzdWAWWx8QAFVcukgLCRtbR2pKvm3lDyh61P2WVyeqk09oAyoDLCfqIdc2ns
	 Srj5Szqvq+d591twzY1QsyyQ/KV9VIo492C7yRV7KggmR0reNFwDqBTDrfMJIThexG
	 aqW8uxVzuntmI1H2DRJq2urnGm9wuPLjitHAFCRLzSUgavNTz8NwfrgbaTidYURaNm
	 WUr9kM8lo3tOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D3D284060F;
	Wed, 23 Dec 2026 11:53:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D6592F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 479FF80F2C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ig0L2JDNtUwA for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:53:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 573D580F2F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=Eld6MwCU
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 573D580F2F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:23 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso16727695e9.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798026802; x=1798631602;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s4U4EB6QlOP8hy/kcTgMc+gSXnHZ+7uUp3gcJuURSSM=;
 b=Eld6MwCUx9gYqKwDpEUygdj2txNm3RXEYuuBVuAvhl2HJIlj0Uh2ZNJrTuHqVfJy7w
 dE8c0yUOss9HqxwubSOTqSnhehq8Yt0agSuBD+MT6xmOryAgB3JzveAtJUI1qHpXjZbv
 VxqQ6ImoIDamFoRMBDvQNtwtqPb5WwSgrE2UTFrfKnbSxAmK7tD/UrbxF/tRqkmZs3+A
 LLPeovq1egL0cXb9vRyPs8l+gqmINO3zTrfBMzjfnEf7wEFkmOffsSDJtiR0SZLbF2oM
 9KJkYHoMNtR3Ulki4CKpi1+apAACBEzFnKa5fD6iIFf7436LG2Ag2VDf3NOtgNArqtiq
 bDeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026802; x=1798631602;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s4U4EB6QlOP8hy/kcTgMc+gSXnHZ+7uUp3gcJuURSSM=;
 b=onr0wsz2F2TgBNlwkz+uiqBoqKOVL3LDtEem72lLJbHnYLYWyO0hN3FiYkY0NEolLq
 xdaJ84ECf8P/s4l+x0VVRO6G5z8pPs7/yrDt+rBEgc8BF2KkQJBAgvjyoUPPZQO8Gpq9
 6yvbSGb61bSaxVElHntmPQUM97pQ651TH0LA6pk4riX0pA0iWC7d9nSt3FWK+ySdMutv
 q8w7fbkvllQea3sZvEGhoc9eSvCK27YXot1AkmSxWCLQMkDaQMhMhSVLhRheBOUZQcQ2
 ppf/GvUBrqbXlA81TR4HwuGUzgD5pIyi1pU74XjmA8nNsmHTuKG5qkUoHeIKEQDebu9D
 dj+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG8m5rjtod1Y1K5gZ6KKmmpMK8G6xQtg96zpLkS13wFFS1mUHDO+rb2JepcVuHe7FfkCzz8wB4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGBfKFttjitRLXgeEWYrQNesxrNlU39mbZ7CxVyOJZwxYCoDGjs
 NHWdVW8AxdZ/4oz4Gtum/cRfIKvQxheRrZLWGhwybBGM5V95kvg00S5njJ3U3wcYjWE=
X-Gm-Gg: AZFdTZcwPevC/QDsgWzAhOzcJvOoGh8ZKKV0fcICfZHGByjBgg4uY7FEK6BI4WRmdVO
 mhqultvI54d/PkZv0xhobcz6qBvzTOnXE619aKwu8uFpf5VRWY+y82Q2YaPyT1PmNqVyD4w9GNK
 dhCM804PR/ey/6HbdsNakExc0k2LPh0873AW5hypIgWHnMQVf5HNZR7tmFbUHTKFNeuh0p7fcyI
 x9d5sIbaPF6xdlwowmYifS/MfdnJRmBEeHJ5M8z6Zapw4jtpbpslsH5WCB+VdI+L6pLpWCfBlPI
 Rmixkle4tpypwaPa286Nx706rlw6iv8kw7piCJ2STOMNSt/yVySKq3Jg7vUs4w6aUZeVBfeIM1R
 frdGgBBxRjzweoADchBbiO7dIw7bRuQM1wMn0QHUJachj3TxW+qhQqgDHc8kpFCdM5AtKUtLXnV
 L2FHijF65ynL+N5cxRm+dnLp0MdvAV8hHsvPNFp4V1SiZAnuzeRYvH/NhoEMH5xr+C7P3nad5/k
 sPA9ozaivuZN+yMH6PggnbLdaXKDGH81LgpOr0zjzrdznPB3sIvbU6Mp3jcQD1CQpEOfdp3JqFO
 fi/vJaUPJq5kLpmCOsqkNed5fbSFCnjTb/gBoq9Fc9HhPOK896YGFTHDkbr0K2CwEcyLBMaaNSS
 Y2ji3Gjt3WX3YMF4ZVEyXhhfKYMfz
X-Received: by 2002:a05:600c:a46:b0:4bd:d23e:5ada with SMTP id
 5b1f17b1804b1-4bdd2aab0c8mr91169735e9.22.1798026801741; 
 Wed, 23 Dec 2026 03:53:21 -0800 (PST)
Received: from alchark-surface.localdomain (bba-83-110-133-2.alshamil.net.ae.
 [83.110.133.2]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm264279475e9.2.2026.12.23.03.53.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:53:21 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 23 Dec 2026 15:53:02 +0400
Subject: [PATCH v2 2/3] nvme: Keep command IDs in host byte order
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-nvme-fixes-v2-2-11f468f7d44c@flipper.net>
References: <20261223-nvme-fixes-v2-0-11f468f7d44c@flipper.net>
In-Reply-To: <20261223-nvme-fixes-v2-0-11f468f7d44c@flipper.net>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Bin Meng <bmeng.cn@gmail.com>, u-boot@lists.u-boot-project.org, 
 Wenbin Song <wenbin.song@nxp.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Prashant Kamble <prashant.kamble223@gmail.com>, Torsten Duwe <duwe@suse.de>, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1147; i=alchark@flipper.net;
 h=from:subject:message-id; bh=5/+5rElHFn1o4RyXyDgMBSPOOUs08Ry/eAcbHTcEZ/U=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrb9MR38sXV93amsXJxT7zZ8bH/xXl+/vsfi0X3L69z
 HahWrBGx0QWBjEuBksxRZa535bYTjXim7XLw+MrzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 aKRjrGPEwMUpAFNtqsDIsHHPbhWbRzMqXixb9yigQPlc4ov76Skv/vyefnDuL/6qkhKGvxKBkmo
 S224bscvYbkm/oasyVX7vY06dYKnplstK3HYqcwMA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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

The controller attaches no meaning to a command ID and only returns it
unchanged in the completion queue entry, so converting it to
little-endian gains nothing. It does leave command_id, declared __u16 as
in Linux, holding an __le16 value, and makes the timeout warning print
the ID byte-swapped on big-endian hosts.

Generate command IDs in host byte order, as Linux does.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/nvme/nvme.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
index c18fcfb380cc..ab6544e09da9 100644
--- a/drivers/nvme/nvme.c
+++ b/drivers/nvme/nvme.c
@@ -130,14 +130,15 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
 	return 0;
 }
 
-static __le16 nvme_get_cmd_id(void)
+/* Opaque to the controller, which only echoes it back */
+static u16 nvme_get_cmd_id(void)
 {
 	static unsigned short cmdid;
 
 	if (cmdid >= USHRT_MAX)
 		cmdid = 0;
 
-	return cpu_to_le16(cmdid++);
+	return cmdid++;
 }
 
 static u16 nvme_read_completion_status(struct nvme_queue *nvmeq, u16 index)

-- 
2.56.1

