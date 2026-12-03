Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1AC606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ynOkiQUX;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=kYVtdfDq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC9F086598;
	Thu,  3 Dec 2026 17:19:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UEP4tvf_Y0ie; Thu,  3 Dec 2026 17:19:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CECD9864BE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318351;
	b=FiSvCvWyYZxiNuS6+8mABHKCzZzJQJGglvyv724sszGYuGGJ5kS/ncgPFGQjx2XiAAPd
	 X6pSIRfvHHqScWtxSmr+RjMuDu8ZdnU6oVRKEBr1t0CsXkJ09ZajzYqdt0zdYRt4vAbcT
	 ZMDxxGiNtXj29nSsp4xH5YRqBWgRG46Un4HxGguUgjKgFyWbXY9OnQfjb5Db16NY6m+OP
	 IpejZ0NumAO3C1uQ5uhr0tzsStLgNGAuStDC1t8WsnrVH81hrFatA/KT3gSoM2LB6apQQ
	 /RcV7A2buSPZOiIufO8h3o4FKEml8fyq7hDEIadoZRb8iM/320EyRpakPwBlf5212VQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318351;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9p4WOet8AkILhU5f/VlUZibOtk9yEUT7JLGreigcNes=;
	b=qgFjdNLnWZpDiQCHJi04rw3N/l8QXkz4y4RIUUnAqKaXCv2bG1vzyJaJZT+CPt0DEk3b
	 vSido5GtLiLz8TUKK/1yBmlezhqOweFpP7Mw0PHgFvMB1KjD7lxL7wDnxcj8KrJ9JhcWF
	 kbfuUIDVaUY6XNKB11XL62qzNFwal6VA8TPKg+ZELGYNBQ2Sj279v0+rSgg1ydMEd7gLO
	 TpFCnQ0n1PPpCH5Z65yYWiz4FYSHT/AVKV2rOyepkyIeo3KYpxKWnCrJ0PPhXFC6WIBDp
	 PmcWsGJbc8EX+ibUlZiLq2enOmMZY4qT3VMKa2c/KKZQGibDmU4XJqLoW5RdK+fnEJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318351;
	bh=9p4WOet8AkILhU5f/VlUZibOtk9yEUT7JLGreigcNes=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ynOkiQUXLHmuuZDCfti/nYL0Vz6R9qJT7sQHrMDeA3iUmKMzIvb3vr5JewBGrNY+R
	 jGPqYPgIKwulCOmxK8QWaMjaeyTukxVc0k2DgY8va4OkOGHsUvSa4Cel65QUFsnPxt
	 BE4M1VQVAso940I0dAaxktsbqccBanjF26jLKsLdCF5lIkpUESZzCm5e8SmsWwv8zP
	 xPgRhaUreVuFTnUQOGryA9+8PSOxQnRZRkicF0QvOZ9Owl7GDGBvxcQg5q3cJmYBvF
	 9tCFHUdneBc034RP/V2Rv53cVYyHvIAaadErN/au9AIvOWn/6wSXox8pXLkrLD/hL4
	 3Wz4/XLMBnGeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CECD9864BE;
	Thu,  3 Dec 2026 17:19:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 011612B0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E75AC610AC
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ncEzoLjHsIx6 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C409E60FF1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=kYVtdfDq
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C409E60FF1
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:05 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so62259f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318344; x=1796923144;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9p4WOet8AkILhU5f/VlUZibOtk9yEUT7JLGreigcNes=;
 b=kYVtdfDqnWDOCwttg4nMT0TTbT4yZEBKgySZd2MSZsCtzVENCMft9QERTXX4xMhxst
 Q0QnQ094wMbMXG1HQVyu3+NxSiz/C0itPrwA0rkJIwu59Nie1LhdA5r42YZOhD5Ytplg
 qQU3KvjZ9N+F1t8OS9i2YVFMCRVaBO3tB6mfE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318344; x=1796923144;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9p4WOet8AkILhU5f/VlUZibOtk9yEUT7JLGreigcNes=;
 b=hpOOxi4d3Kc49RQuz8OiBSG4fIfl/cA3cEDBCtMqHtysOZbNzyWaj9oicoVw+9cIOw
 iB1m/2jLHgvmpa8C2tYV12/8sXWNSncBjQSuOJ2rU0z5S3Uj7u1UZMYBprkF/Cmb3+Qg
 IdBMJe/QSmc5L4ti5qpkk3h57e8nq9EkmA6n6WmA1mJtPh16OMe73CCfLZ4d+WCZpv22
 gvhe8KY3E50pPK1y3kWRxBLcOJ0LXmDtjnhiuLg56ekhdOuxjWmNzp46bzKynxS7DZOw
 tSXYOOVNvtwbit5r2zTDVScGCqk7G0lZu0OHJFCil8AKr+Vk/SIxREVMIhg/j4cLVy+D
 cMGg==
X-Forwarded-Encrypted: i=1;
 AL+hErF399UvaVmZONJnvseRZ4KED9eqyKS+nwEYcdN7xBhxnBS5z0SYf1EfKT7u0KJkMGvFXLmTooo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+Apf4LFGEcDvr2GDggXgeOQarikSCAZ0rlNMh9YrVd+1iCKakK
 orIN905KMQWYzF14TsBVVvWqdjwA0OdgUrSPt+qcec7LbRAVP3D8kcKZjlclKTQedsc=
X-Gm-Gg: AZFdTZd+rwNcGO4H0y6BVYFQmDdeQQIgabff0JsigkQkol/FX5nz5V7PDN+weBJ5ux9
 SyLnCrcCfu0Oftu4bJtil7XsbhIKfaYklm4iLYvm8n7cY6zUqPWoE5QWPJrtTELZ5jXKWbXxa0y
 0S3HbmKTEWOw7BC7/Myf/SWzMfpCyKAM6hKSJCFffL6nnbPUcp1/hkB/kobzAbnMtG/Y16SRtfi
 uemS/Edx8mPvWHc1iAqubz/7OwumngQZwsf7cg1SOIxUGQYprHPTD5v5Q1TC5zYgHYLP5SFVTos
 UKzVn/aL10jxUkzefiHJtLy0Wq8vWVE9qBkJOMqjhLMA6Xqpqtl2yzKBG0OeeBfcOBrtQMu5wsU
 /MbmTAF0NcwXpbVCzSChlL5zbg4fWIh5telIhrFDWlu3hJKO8+llEz4U7r34D9j5vUrC7AYPiaH
 G2m1KfUclGQASi9nGYyWHLK8QD+xkLIV1FegHGldzzsTvR66/byo0+hmQZ91zoMknx1c9YdvQMr
 BumTMWGDVHCivm0WcYsaIuWcpkPmKZwXVhAL9DewyXGrMlqZ4hANdoUsro0yu+RsGBdu9njcFmW
 gVozytnFjIeZUhWzYmuyz+It/UDcdVTypDzN8+igd1utfiid7th1C/ddntWbKbkWDawyg8uhh6M
 p3fCHnukcZ3c709lloOmuI8/UiAVh/XW3MTEngrSP016BmebOhNbz1D/t2COE7DRo5w6nOKN3CL
 XoFuTon7CYSpwq9kmxUQrsHNWsOw==
X-Received: by 2002:a05:6000:2990:20b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4abb0e46a25mr64637866f8f.18.1796318343736; 
 Thu, 03 Dec 2026 09:19:03 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:03 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 02/29] arm64: dts: st: add power-domains to sdmmc1 on
 stm32mp231
Date: Thu,  3 Dec 2026 18:17:47 +0100
Message-ID: <20261203171852.62649-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The sdmmc1 node was introduced early in the SoC bring-up before power
domains were systematically mapped. Add the missing power-domains
property to align it with the rest of the peripheral nodes.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-3-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: d92944ee1693b20c71215c3ad1a1661f05e85108 ]

(cherry picked from commit 38e8d79eac568b36a01076a5dba1e85676eab895)
---

(no changes since v1)

 dts/upstream/src/arm64/st/stm32mp231.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp231.dtsi b/dts/upstream/src/arm64/st/stm32mp231.dtsi
index 9e1d240888ff..0feb8943efae 100644
--- a/dts/upstream/src/arm64/st/stm32mp231.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp231.dtsi
@@ -727,6 +727,7 @@
 				cap-mmc-highspeed;
 				max-frequency = <120000000>;
 				access-controllers = <&rifsc 76>;
+				power-domains = <&cluster_pd>;
 				status = "disabled";
 			};
 
-- 
2.43.0

