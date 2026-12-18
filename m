Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D47606A680
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 15:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zD7OeaZI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=seNli44w
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 391AC410AE;
	Fri, 18 Dec 2026 15:32:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4_c3wdDzM_jE; Fri, 18 Dec 2026 15:32:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 88BEF41071
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797607921;
	b=P7UdHavIB2+AlDOIDtcIWDJr2ZKI3jRfHGVP6RbuS/Yr8ChVA8WvagDgOhU/wPr1rD84
	 92zgJ1tjYNlj3ga98WwxCZicdFFxBtroMhMtCnbsC6i495saZwpWgS+DyDPQi7FjknVx0
	 GlxC4LOZAgt29oEEYohlC4vBJxXDC8dPJzl8Dl1QhdLPHuE5ivmYolBvv1wfa02t4w8a6
	 2dNECtHMCVGkOecVUKXgvc0sUe2o8kxebBCjS0HgNtPArE+ps9LVdHxmo0zT6BEQ9m6Fm
	 xw6a2fg2zA0h709J4ebHTx21/YbsZPhXf3Oiu+GGEsSOm7Eni9rk4BgSHVh40IwWNIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797607921;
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
	bh=YZlr3KLlx9et1PtqUP7TGsIDS246FVawcP7j2aK3uxA=;
	b=swU0DDx2aNvoJMgyjL21m85N8BnwOVdb5pgri1j2CHBMICWo+zuETGdyFFBxgUp71zFt
	 XRtYnlOX9XMp0vJ5fsC3S5w4G2X687N6hYoFiX6K/PM6ovSz2D+eHPjpwrfJzBIbT2Da9
	 aSxz8cfe67RG3LIb2gAjQ55pIdXQcyt/6UzCF0J6yG3UyAuJNW3RZ1cqTc5DBdrm31ExB
	 A1pVv9eVI1fjiGSAZGFFoEHcGh5JHn+pELEF07QiinBOcDJwvYrxMJLD9RSAviW2gBxtZ
	 RsXpm3Aq1GLs3Hvk7+wkGpAx1fgb7LHnoj3LsI/EyZ93gORpuVPURnX8EjDDjX8ACuQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797607921;
	bh=YZlr3KLlx9et1PtqUP7TGsIDS246FVawcP7j2aK3uxA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zD7OeaZI5pCBoMNzxDMuaebQAiJhCJNcTQM9izRl6y/u7GOJBig85bTd+EJkE5lOo
	 83Z4ClStSJfRLZ6y7EbTCcrRJB5KbZb23UwMh+Op/Hy50RaUtlRDKmaf0eIdUttXvL
	 OrwImSO2FtxO28VVqZEXl9JOfEG/v+Sn5cfGQDyl1nqU4+naGjNH+oQZsFU4SxFQuF
	 nQp7PlMCWJKBaT4Cts6l+BR+TrcQSxNJbTCVlB+X6rxIp2mcFChwSpDRzh1tUMIKaP
	 EE6mESJnrJbiOqyVJ0XPBnHthfMFtmtpvuO4wqfHalRbsMPBKJJw46ni2KM1t12uMz
	 LnbTb848MKcYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 88BEF41071;
	Fri, 18 Dec 2026 15:32:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 681C12B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:31:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 44DF060FA5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:31:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fVcGicpINWSf for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:31:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3AF9E60833
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::431; helo=mail-pf1-x431.google.com;
 envelope-from=nathbappai@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=seNli44w
Received: from mail-pf1-x431.google.com (mail-pf1-x431.google.com
 [IPv6:2607:f8b0:4864:20::431])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3AF9E60833
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:31:57 +0000 (UTC)
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so1154550b3a.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 07:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797607917; x=1798212717;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YZlr3KLlx9et1PtqUP7TGsIDS246FVawcP7j2aK3uxA=;
 b=seNli44wqa+p41wTmKqi0fotGr+1WO9I1KPUKmgOjokOl+SQrwh1/phDLIUxVCf7sA
 8rmqf/Whpvbr8mpKQCG0FM2hD62sANdjYOv5nheVr5yd8UINrNkkVrgCBHmc8iDw8sqZ
 a+tSQ58m4bAbPKRYvefptRXLcqJmMSqhYHvLgcUe4Umk/18aU88F1gmrA+2KB/1+FHAF
 PA3qQseyC7qOuFih8XwLcwiIMnK9ggwmr87uSGhzQNM444urLIbw5zrwXdVrDjTgh2nH
 pPdngoFsx2c9O9fx2iKavpJAqybukUwlp/o82wzW5QuxtMEDEJZcRUhq+vFg6GKvrsmU
 eoZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607917; x=1798212717;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YZlr3KLlx9et1PtqUP7TGsIDS246FVawcP7j2aK3uxA=;
 b=DNTrflOZVmmNeWjVSwxotTgaAbtOIj0HxSfehxc+1wdK2GXJ2vcPIZCGNjHRmcAkLw
 lu+gJpuLNICBo5GB4cxQoeuxbmPXfHuKQnKCnwMOKpgFjcWF9lRuGkbOcmMgCI/WNcQj
 Q/CN85LYRZB6NJn+0blBHJdVExJSA8YcFsrIuywvAnCnawCAj4SgIxL7367w+clPvKkY
 yDHH+P0Xqux7+P78y3yhq1MUHAWBJwsDJ4x0V3ZZ7uYi1aPumm3YNjKSRirFxBRFaqHk
 86N9hUxU6jbX28uVaxFTYZX5F45i0hWowj22qHe78eVRXbZ7RSVopf72huTxSZAQfSgW
 QgXw==
X-Forwarded-Encrypted: i=1;
 AL+hErF2q6zJZH3fhb3Qz7n+F8U6LCV5Rra5mB4WDuo2we+0vy5l1PmvDjS2PoQgyIB2PwrNvgitBbo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHVdHG6NiniTL6oNZwVkJI1Y7jcY5K2JGA15OvCjwomVD1zHKox
 7Y6HAak16DQB8PZlGDZa2ox2gknFQ7Np/Z8DLK8Z7H7iQ7M63V0Qj4w1
X-Gm-Gg: AZFdTZfjKlusy4xHydq9AFVn7EsJS7WHsRJV3Hg139J75OGHofK2lts/rDPbVIsTROt
 WOiyddZllHwbssckagwMmtLIIhiyEHMwWOiKIVRvqpB02MgnxIV5fUXqt/ogvi1YcaqZhnBzhwZ
 w4EOW6WntucJVS+iVy0zaMsNpwZJ5zxL+7D4iztRb264z9LaLrYY2pRnMujjubg5NYTUCC7KAGZ
 NIApTJqEKTTmHBFnstKd2TzhPATo9x2OcNnD/huIhqLQZcCnWMvBk85SBCs5anJjha/1E9TF0Sz
 Qfn1rR6lcIhCeI5RIZvd+5xcX2kY6m9d8lWUQ6iWqEneDGqdI/Uvp2mfzJfr4XdiSJp1crkOQB+
 plTkpyqEo3nqEbp2Iv2etVOgfIbB7tjGsmuIeUO2kRRf6kTAOYooIT3Q9rhE/AKGaI8xhT6rwr4
 8mdmXmKdBmOPrwWYXCFSdG0fJ2Vb1Aq8maul04Bc8ZjdMxR4gBAkopGxr2z6nAy4lc3mYf+SKDj
 b+KyxbugcO57LYj+0cLfuAHV5CbP6+ttVHxev5l1zRFpSZWYA7QwudM/mSYB/QcjQON2CzGRWgz
 sg61gzShxXgWFqC2Dpn/x4zTK5k9hxyC+QvpsM9o9nq+0l4/NK++SOMl
X-Received: by 2002:a05:6a00:298a:b0:8e1:af82:d3b3 with SMTP id
 d2e1a72fcca58-8f22c59e858mr2341351b3a.23.1797607917018; 
 Fri, 18 Dec 2026 07:31:57 -0800 (PST)
Received: from [192.168.0.102] ([223.223.137.62])
 by smtp.googlemail.com with ESMTPSA id
 d2e1a72fcca58-8f01bef44e6sm9620692b3a.9.2026.12.18.07.31.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:31:56 -0800 (PST)
From: Biswapriyo Nath <nathbappai@gmail.com>
Date: Fri, 18 Dec 2026 15:31:34 +0000
Subject: [PATCH v2 2/2] configs: qcom_defconfig: enable RPM regulator
 driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-qcom-rpm-regulator-v2-2-8739be39660f@gmail.com>
References: <20261218-qcom-rpm-regulator-v2-0-8739be39660f@gmail.com>
In-Reply-To: <20261218-qcom-rpm-regulator-v2-0-8739be39660f@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Vincent Jardin <vjardin@free.fr>, Johan Jonker <jbx6244@gmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 ~postmarketos/upstreaming@lists.sr.ht, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607899; l=632;
 i=nathbappai@gmail.com; s=20260718; h=from:subject:message-id;
 bh=Fs2MgdgqzP6FpDaL/dI2F6B+nLjyU9HzzJaCVaNqiko=;
 b=mCv8LugwaCclUHpFVCHdF/1byVVEowmESnOlhOkhe6nsM0bOHSOd5wX04f/nj7a98FjwcSX6E
 I8ppWzFLODQBop0O/KPdzweipm485JrHYQHIFlVT4r4A4lt6Yjf7omC
X-Developer-Key: i=nathbappai@gmail.com; a=ed25519;
 pk=ATtK28d7wNTkFPtwgWLEaJ1T7ikcnGabljPw7CKsQ0Q=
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable RPM regulators by-default for Qualcomm SoCs.

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Biswapriyo Nath <nathbappai@gmail.com>
---
 configs/qcom_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/qcom_defconfig b/configs/qcom_defconfig
index 7c58ed43c11f..eda003dcd18a 100644
--- a/configs/qcom_defconfig
+++ b/configs/qcom_defconfig
@@ -126,6 +126,7 @@ CONFIG_PMIC_QCOM=y
 CONFIG_DM_REGULATOR=y
 CONFIG_DM_REGULATOR_FIXED=y
 CONFIG_DM_REGULATOR_QCOM_RPMH=y
+CONFIG_DM_REGULATOR_QCOM_SMD_RPM=y
 CONFIG_DM_RNG=y
 CONFIG_RNG_MSM=y
 CONFIG_SCSI=y

-- 
2.56.1

