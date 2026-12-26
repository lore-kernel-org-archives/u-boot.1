Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A47606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 09:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CMvaQtkO;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HEkzjGJu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C769D80CF2;
	Sat, 26 Dec 2026 09:53:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z1iNmC9B495q; Sat, 26 Dec 2026 09:53:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E409680993
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798278784;
	b=D8apt11+u95073TyN+RiywSu4ppg6R35Ag+Zo/rqztyiMzm75licFaBNnGyGl1FcszWO
	 NI43aCx6cEgbF0moyQ5d9c+cuxX2UeznjfJ8TRWjNVeczZPG7ZoqVO3yazDwmzXahsUGT
	 iHpKmVGwn0mSVcssWx8lVHuMZZNhN5zmdlhIG2rdwgMvtPd6qPSqpPddE94h2+u21dcXP
	 v23UBmp5teAEWL+qY3ThFVScHSCLTJEwLyeoY5tJBHTCGazbsA34clZNy1T756e9hrrAx
	 baqbGgU+cSUIKMHJKdpsK20L1N4CxExlRdQI5R+BREpmVtIO7z9kqU30dOChNyUbMRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798278784;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BIq00b1bLcaD9VboE28cC6GPtEdygVbQkzoQ3GsmK8A=;
	b=RhzBgATXgFkWQ1aeML3kT/brpNfN+tzAEjl01+bbsUN5RP6m4hKwZqFPylCQKNxN3RJr
	 IdRIIILA8N6d/QohVfuTVKnxLxhJONSHS+AWiGNs6Unv7lCo4t5bToQPQ9uI748lKkLGm
	 9TjbOMB7iYk54dZwnD8mBNzBiVopsdsEdbTaNBRl9U6dqLOQZYbhqyKKOQntUStxl4rL1
	 RTwnYraodzi6fgDKY48Rs7qb5k8JYEovsGVkzWZ68yTickhOc/ogTdu+2lOVYiFaSvhYJ
	 cgDtqKMnNPyoYoeqG/sSD//aTu6WDVTg8IHlupPp8rlZMU+ZZ4V42P1K16t+ErJChsA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HEkzjGJu;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798278784;
	bh=BIq00b1bLcaD9VboE28cC6GPtEdygVbQkzoQ3GsmK8A=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CMvaQtkO4z2PMr00eYfSBBLxryTc0h1w2inKs4945ejxysgPxdLyJBcYJZ1Y2gz5q
	 CCTZE8r3ogGPXs5AuBA7IJXiosDoaPcNkUlfVRGR7ZgjlDzPVOsUZ2VwwKctirops/
	 UQlI8YzGuNyoldr5bmFKoT9DUjxIb/vwMJpOfXP1GY4xmngVmBwQkDAJHYVW4jxyHO
	 V8J44AwWs/mZ/WC5vGa/OmRFvTSOpSg+pVLjacqyBcAJj0TbyG141Yi2Ud0d0IJw7W
	 1O3rJBH//AhVsXXbYk0X9YvuzXtisxEZdpBEuJuNkTIhXLij7xsL5g3L0llveHeA3/
	 uQQN132CZgHVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E409680993;
	Sat, 26 Dec 2026 09:53:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B61FD3
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 09:53:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0160080993
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 09:53:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9socauw_L8aK for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 09:53:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3AE2E80937
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=HEkzjGJu
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com
 [IPv6:2607:f8b0:4864:20::631])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3AE2E80937
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 09:52:59 +0000 (UTC)
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f717c964faso33518385ad.2
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 01:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798278779; x=1798883579;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BIq00b1bLcaD9VboE28cC6GPtEdygVbQkzoQ3GsmK8A=;
 b=HEkzjGJu2EFCIS/vbFKHc0I6P16h5YgzzPCa8fD9v1KJZv9OYfjnsdNX8c5dcTVgVB
 5fk+nlDYv+tx9Xjw90E46cXhyXbSxmgj/+eGJ1hYNUKZMcGpx8OMXFhZIoxM2CFE++6w
 FaDrMn3cmMHVD+Lv4We/YLhnRE5n34kT6xkyVW3EqrXWKn9idWVfCe2z8h2LRDfTMmAx
 V0IQQgsHuni6x5LaTDfocZnPWKkm7MxVUycLSB2cBkkGRjRE58CKDt/NzSD95fVCAPaJ
 J95nJAyJs73Nhu9DSX4bzc7XC3co45aCicZo7tJoMoIJj1HCniVObIVxT7xtivQYt2Jn
 mziA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798278779; x=1798883579;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BIq00b1bLcaD9VboE28cC6GPtEdygVbQkzoQ3GsmK8A=;
 b=CjmgEuPhILPMW3pml0cX4qDOSB7CEEPU1PzibBEUct7teLMJ+ruknR2Uk8OJSathqw
 /J/Y9LeLF0oUInxO2tuKlS/JyaLxau7XrsA54Qyu6N1rU+KnxqtyXJUNxr+4fCk2eavs
 w97MyoM0Eq6MpjrwHXwBkMMtvSfYpkZFaMXefzGCnrLUm4mdHnJl+9kmkFZUmm6M7XJB
 HmDoKg0CL5sWSejQkcTLPiqsGQXoaZYo5ThKaLQLfyP7oN3TIJgJt+K2LvKeCakyKEVH
 dcYBa645zAXABIsY00YUPWRI3V4HGujgDXP6u1J75+UrvJ2Lwbk6B84s+1RbxhzdehhU
 z5Ew==
X-Forwarded-Encrypted: i=1;
 AL+hErG6XX4ut0OVwRwTphSQs9jYGSOn+myUbyLUwCBizajwG+Gbyc2V5AOj+hDusdwNOpYdQkKNB84=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE+IeJbwOx5HMmHdLK/CtNPidM4f8FggKEiRbfurDN9yfQRRoj/
 aHy68eYzdKQcMzl2hgq2H1gRn1mFM+Muri+xnS0g7U6WBtUX165NHE90Pa3AxGEdjA==
X-Gm-Gg: AZFdTZeJFKHxwkd9HI99WvyBgiYEEYUHOOkhjiuSbzcTZwQnUI9lAVTWwZpx+p6QaZj
 OCNLvZKm3GMHhhiux6E8cBWw7yEqtnfQrPCBeqAK2yO0iAy0szVZzHZPQeudpVX5VNJXjENunja
 Jh6S+4LoND2CgzV4APB92R6+5oTTHVshgE7tuTKWfkxlvdtp1UJ2QMpedIBxh5iVRgx7hEuzl0D
 SmwPG+7LCGsYmZ+6hbnyr8me6AqHiAGY8TE1UqX/Tz7vqQeD256u311ShSW6HO0rejPTQ1N3Zqt
 NT5BwJ+cnnFR+vBRVgf0sr7ZCt/eHpRUHvPUeKgTnbx0RvWJd9o5H870OXaxY57/JnpTCrnMlSp
 SeMqu6UGPX5pHS73d+4YinQaKeoFY4bHGTlDnPVaVerDdcx5TCUWm6Xdi9fmolq0peUU3tnTIYj
 QNMfpAJf4DC7LhdFOtjFrtrR+YM5O3tnDZlV2gXh+25mZJ76ixNu7b0+SnQUdN7QAQa8KO+ntoa
 uRRxtFlUtbOPAn/Kn8myh533kKGqHi7qT9qWA13m7JlaW8i8ymcItDcYraEfR4f7ydI3p8eFAET
 DAGZxtt8xbtc14ZQCjvDp4s6WaXg+FFxEpgf27UlcI0DKufXuKJ06iB7uP7RkY44tSmkL36ro1b
 4cq6AM85i6xvS6BHHg9G28POlxiSluVPyM3Rq+A==
X-Received: by 2002:a17:902:cec8:b0:2f5:9a67:c166 with SMTP id
 d9443c01a7336-2f7723811camr131480485ad.56.1798278778732; 
 Sat, 26 Dec 2026 01:52:58 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58d8ad16esm145823765ad.60.2026.12.26.01.52.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 01:52:58 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Bitao Dai <btdai@terasic.com.cn>, u-boot@lists.u-boot-project.org
Subject: [PATCH v2 0/2] configs: socfpga: Disable UHS on the DE25-Nano
Date: Sat, 26 Dec 2026 16:52:51 +0700
Message-ID: <20261226095253.3047698-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Disable SD card UHS support in both U-Boot proper and SPL on the Terasic
DE25-Nano, matching Altera's downstream defconfig for this board [1].

The DE25-Nano defconfig includes the Agilex 5 SoCDK defconfig, which
enables UHS in both stages. In U-Boot proper, SDR104 tuning fails and
untuned SDR50 reads fail intermittently. Patch 1 disables UHS in U-Boot
proper. Patch 2 disables UHS in SPL, which is stored in QSPI flash and
loads U-Boot proper from the SD card using the same controller.

Testing patch 2 also required the separate "arm: socfpga: agilex5: Fix
SPL boot from SD" series [2], because without it upstream SPL cannot
load from SD on this board at all. Neither series depends on the other
to apply.

Changes in v2:
- Add patch 2 to disable UHS in SPL as well.
- Clarify patch 1's subject.

v1: https://lore.kernel.org/u-boot/20261223113848.2638824-1-jjc@jclark.com/
[1] https://github.com/altera-fpga/u-boot-socfpga/commit/02708b973034
[2] https://lore.kernel.org/u-boot/20261224115754.2810223-1-jjc@jclark.com/

James Clark (2):
  configs: socfpga: Disable UHS in U-Boot proper on the DE25-Nano
  configs: socfpga: Disable UHS in SPL on the DE25-Nano

 configs/socfpga_agilex5_de25_nano_defconfig | 2 ++
 1 file changed, 2 insertions(+)


base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
-- 
2.56.1

