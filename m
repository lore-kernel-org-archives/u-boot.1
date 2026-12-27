Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B48606A31F
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zx8E3xAp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKqLXlpL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE0B040609;
	Sun, 27 Dec 2026 00:18:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EwtgchPW2v-P; Sun, 27 Dec 2026 00:18:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 10050405C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330680;
	b=KBgKUmQbiDpjNBVLn9JkKB2pTBQ3+T4wRYL+7cUvq68nGnB6jrpAb/VHIKi8MRHiRcix
	 vEMtgskEoc6GGWeeoOeNzfn5uW1hz4KJF1d7HMNdz0oLPQO9HOsSpKZlUz2K5QUvg1lhD
	 8+HZgnRbsk+DcHp9zsYhqWNSg35EVnCGZYCfaEBHFbqdrPdrBc0Oc1DnPCswnLJZLU7qE
	 93v8bmTOWMQxhs+TGTy6Mo0d0XJ5651VdW2PzZbi24lrJIw85/IEN8Ppfldzizp7d/0K/
	 ssVS8dT/4RWIsxZIo133rfs18iPdmcpDJX2iZQYbzHzJ0PVkOlsGYFG0OkBpvRZAxUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330680;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QSwTL8BC9WJ/i5qLPzHRJX35AZwOYQuHDTlXk3OTQLQ=;
	b=DHVFuNu/SxVRRROhkNLUvvDUJTJc4oJLzsmCxjbg8wSUrDpPReA+qqD2lYiAh/bxC8CF
	 UH3PpfQdXjPwr8EMhvPKzVC08P/JwwWKOyBuNa+xkIlRXE+6qs2eAQzRKeHh4FmFimWD0
	 5PMemuhKmL+ujOL6lG/UCpxdEb+S8vzrCw1Z8UwVpaLfnN6fHQWIb31KTYscV7PppmxvP
	 HdNg5IQ7LenWs/RHPvY+KXPplRV5dP2vArYly6lesFz/wAxRgpFDZQfM+LxGQSp3P3SKh
	 +zZq1vUv8D6J7c/U16VZtd/hsMxjNbpnxiuSrFn9BkoJVMy8rqv4SDLGWIFCQ19+w8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330680;
	bh=QSwTL8BC9WJ/i5qLPzHRJX35AZwOYQuHDTlXk3OTQLQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zx8E3xAp4lkSzdWcldRb8AfTcXRrdNXNnH4BuwF4QUfv/uApKzuD95xWxoEkaQ4Nq
	 6ddzbqfnA6nWQmQAUVL5l3tjvigyS7rMK/2/GHMgSZoqSUSrI9XZdK2nur7NdNzdXY
	 9hoiycO79/AQiRHBI1jmQl7DafzD4s0SlVkgU+j8rlyK9+vo22F8a2U4VdLSLY2ntE
	 skaWeXhmrcpyPhzjmBwKIs7qJBQ+BVAYFf2JQEO5BDL70SZfIpva3OqGP/3Tu1eYf6
	 eoRPWaNWnIBrSYLrUp0i5JEBI+N9FkrIIAt728rgWxKz+g3wyZxiwtZ+mfaMIize8B
	 Mu+Hf+aLygG8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 10050405C0;
	Sun, 27 Dec 2026 00:18:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F5292A8
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AC95080C3F
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zyd9Hdx2GLO5 for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:17:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A797D80C10
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AKqLXlpL
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A797D80C10
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:52 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-86611ce2fabso2717471a34.0
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330671; x=1798935471;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QSwTL8BC9WJ/i5qLPzHRJX35AZwOYQuHDTlXk3OTQLQ=;
 b=AKqLXlpLXB0phtTylC5BeickWUbU9WygR631OGIGjW4y/SXSZ7O2wr8T/rr6yYdqyW
 wuZBrAoYDtvT/BB5ADsxXhf1vWll0EwapyOLRY7w7zFUkqHGx9Z2EsssbxJf4Z2H4IW+
 XzI7GaJtQKvqG2Ycx6JwCABpZj/WmiM3H52n8SJGVACzSHJ4q+nrcGVXJc5wqeFagxQ7
 esrXfyD8/7v7Zu/0uP7eCET0wGbdCzbtMr96UBdtpL1yIGk0MN5d6mQVeOumMlR6WiyY
 Kr/Nz+yfPEjVCMKUg+teHAtNvYBZY06xZNipDh5Ewtc2t+4GBTEsG6QDwouWKGQMJjA/
 xujg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330671; x=1798935471;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QSwTL8BC9WJ/i5qLPzHRJX35AZwOYQuHDTlXk3OTQLQ=;
 b=SG4ICh78JB13EL85zt+B8M5yK1U6+u5BtJuxDmiUcBX5eTZ++BiiLycjB02oDRt+wg
 Z7BR5Aj/YAFqss4BS0o9xVEvxXTbrVK+qKR7En5uKLu7voG1WoRZgkYxh7bnHZLUH2fT
 dailRYKMdisqq0X3To/ZuEOGAAfCi0E5UUWmX8yMu547AIHJEraAMQC2+ePe7XCHFVxa
 1NhkJMUOJtzw/eV1L7Ts4wB9SaRnyqWc1DtmSltLarKV9+oxTyj7SKcR8mGimam1desL
 Xf2obnY0vDFaS+huTqxPPwl/xj2/LdAMaeNnb0ouaWrHnMfsd6+SG73Hzru56Yw0Z9kG
 gOkg==
X-Forwarded-Encrypted: i=1;
 AL+hErF9sFoDoxmAYz4/2lOTr4tid1szQolwqeoxQvHwfw7IK5JUOJdFioE6fUGnbE/ea6WvpXSgnNk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHG+O6tRYIMZJiIXUYt+7f+6MKPNshwDuIJgz55KTwbRSxuidKQ
 pQyrzwrvqvbcJYna74dJi7D59cIh04iKVBIiQpeguE5m+KnCvBVStCfvI/2abg==
X-Gm-Gg: AZFdTZfOm06stkrgavmbGK2tVmdNL6mydHXYMUAPlNd34ze8tGcFV3isc3Gep7mRRt2
 zJB46m/XzoyCNL8L6R0fu/t6msgHMCqjFI2N0Xh2O1ny5gj632L3/VsPpcUCnZhe+DVjmCJuW0B
 q8i3UWJJfOXyAr3zy7AeQfeeMqo6x5xPsXLoGpfFnKiSG9EPs0K5Lr2N/6EQ+RXEYRDf32QZY25
 piQUS2wBMVd055P3xKzSW9dZkFBz8xpsLmz10ZU2UiF+SmwaDNXpvJzgFG3HWAaKxcCRetn1po6
 hVeNdZzV0C5fAr1LrfSEKZLaCsHKBnPfonV9SVXZyEIVw/wKybrHE+3j7+S7MCr2YStUmhijFBV
 ffXkiloKddtX0HOFfhH8DPCruRkjxUZ2TT0Y/9AG93DASgH30kUcenJWrJmCER0VGTL5Dv7AymI
 g44eHz6PNFXM3quDr7Qz6lyJ62oXbmp9XKtJ56Ok24SWpHJdcmakurJmZBm+h9LQiOZXNRyIzVG
 Gbos1VVDxbb4PAmMaau95fdnAWXa3TeZaPn+jFQkWh4XPMN4Xtdoy6OtLa3R87YXsm80H0xDXzT
 LOl1AN2f/7zjFtdurl8HoC339P952V7jrFG2JMgFNdzJuVskdPGl6r5R3DBSt1LoAGgVIQ/rKiu
 TViOBtNteQaa4b+vBvBDq8KKvidJxo418OiBiEXrVxQv92cjkgU8riqedfnahe8dIHjyCQzhqy7
 mlXA2RoUafn0l4P/vnbh1VNN7Xe73IEIg18On8WtWvqvvZJro8yrehNnCc3LzTUGIsS0XdTBohJ
 gA=
X-Received: by 2002:a05:6830:4129:b0:866:618d:d77a with SMTP id
 46e09a7af769-86684027322mr13559803a34.7.1798330671559; 
 Sat, 26 Dec 2026 16:17:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.17.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:17:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:23 -0700
Subject: [PATCH v10 04/17] boot: image: try all DM hash providers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-4-923fb363742a@gmail.com>
References: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
In-Reply-To: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Ion Agorria <ion@agorria.com>, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 u-boot@lists.u-boot-project.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Thierry Reding <treding@nvidia.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 Raymond Mao <raymondmaoca@gmail.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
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

FIT hash calculation currently selects UCLASS_HASH device zero directly,
so a provider which does not implement the requested algorithm prevents a
later capable provider from being used.

Use the common hash provider-selection helper. Retain software fallback
when the helper returns -ENODEV or -EOPNOTSUPP, including when either error
comes from probing a provider. Other errors fail the FIT hash check rather
than retrying the calculation in software. The FIT helper retains its
existing generic failure return value.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 boot/image-fit.c | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/boot/image-fit.c b/boot/image-fit.c
index 160d77dddb2..23ef0001ba8 100644
--- a/boot/image-fit.c
+++ b/boot/image-fit.c
@@ -1366,30 +1366,22 @@ int calculate_hash(const void *data, int data_len, const char *name,
 #ifndef USE_HOSTCC
 	int rc;
 	enum HASH_ALGO hash_algo;
-	struct udevice *dev;
 
 	if (CONFIG_IS_ENABLED(DM_HASH)) {
-		rc = uclass_get_device(UCLASS_HASH, 0, &dev);
-		if (rc) {
-			debug("failed to get hash device, rc=%d\n", rc);
-			return -1;
-		}
-
 		hash_algo = hash_algo_lookup_by_name(name);
-		if (hash_algo == HASH_ALGO_INVALID) {
-			debug("Unsupported hash algorithm\n");
-			return -1;
+		if (hash_algo != HASH_ALGO_INVALID)
+			rc = hash_digest_wd_lookup(hash_algo, data, data_len,
+						   value, CHUNKSZ);
+		else
+			rc = -EOPNOTSUPP;
+		if (!rc) {
+			*value_len = hash_algo_digest_size(hash_algo);
+			return 0;
 		}
-
-		rc = hash_digest_wd(dev, hash_algo, data, data_len, value,
-				    CHUNKSZ);
-		if (rc) {
+		if (rc != -ENODEV && rc != -EOPNOTSUPP) {
 			debug("failed to get hash value, rc=%d\n", rc);
 			return -1;
 		}
-
-		*value_len = hash_algo_digest_size(hash_algo);
-		return 0;
 	}
 #endif
 

-- 
2.53.0

