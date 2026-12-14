Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549BB606A329
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 15:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ThlxoKKP;
	dkim=pass (2048-bit key, unprotected) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=j2kehKbE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 265DF80ECC;
	Mon, 14 Dec 2026 15:15:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RXBAX1-fVrdP; Mon, 14 Dec 2026 15:15:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 74DBA80E9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797261349;
	b=h3OYHcP0KYxiuGUkztJWuPHO7EDZtANrm96P/SF+DfVF/Y5BcBlJGUuf10BpRi7MzEp/
	 JYqxdAL8I0IyjUWaz1luglkoG1CxfH+0MsdcFNiNc3u/N8P640VY9KAFMQ1cq0++3hgoY
	 OHr/Tq6aSUOtIEcAT7jOf477IJBO9ZJ2sS8k6HsGP8uNIbEnLFnh5CLSkksDN/HzVU4jn
	 vP1ZzWKxGb/uJWaMkA2LDFUPj1DmX2SEGTWEVPsOec3Cc32/GIqHxwaU+MIbTjC0eVuvt
	 /ibrs1A6z2EbRCxXbxMogQKVyz9VicU6h0YDXfZnDviEQmSWjhK1nm6884JgtMeHF/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797261349;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=iMjP1CapHI5D+D4agfLhbxCUN/vHYzsODP9pKuB+M/Y=;
	b=fR2nxV4Kb2TMQPF8JqI4miMDOuqIm/Jad9Ix3/5VWcVpIZ76YNlW+7PK0H2CtEPjzmqg
	 dn5Xxh+eDrkmh/yZYHLo5LanMgNJ93VqVfPKTwnOxh3HdkSQu8kg+puRtDM/qwNZQ3bAj
	 XKjJ9hnSKxgvi8LQCPf5HPN6ad+O2PqN2xEpDQSryIOLVghATQMWeBHCTn1ivHIDg/BFv
	 tY4X7y/Wolywe7VwcHgipoJc4Hwd1ZrKETtTKGx+fE8wfnWXsUimBL8IMgsUxE0fCvM2W
	 MzJiTdliIMXs3vpxvHJFSzkdWZMzyivY9fEENFMD4NktAJ96L5kfJzfZHrVZcmO0d2g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797261349;
	bh=iMjP1CapHI5D+D4agfLhbxCUN/vHYzsODP9pKuB+M/Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ThlxoKKP24mVsM9184yoS4QWI/tyE89CDEeGBnXztHPbAWiQtxZz029xdpnPJK5b8
	 0giUEIqL4SANHvYZaO+aa1qv/DXKQd3ENyHvflPkb7cm1RDBxTkrHCjGbBL9B88TNJ
	 9hbIE896KegxV2wsUgohfyIHvGRar0hrBe4ibkwKikl3ip7tG9AMjk5Gw5KZ5byyoW
	 EZQa2F2X3sij9lHxBhokSHF51SbCS+fXry2K3EG6U0bvmDd2SS9pXzI7Ww6CgeMixd
	 gCJUS+qhnq+33rt8EZpz6PAlFnuYSVInM76fagPbRZuKqH3OX7plpNX7l8b/u9XMiC
	 Hja57AShUNCmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 74DBA80E9C;
	Mon, 14 Dec 2026 15:15:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B3C42DF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:15:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8C83740103
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:15:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fgsFULe9Dw16 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 15:15:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CC2F0400E2
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1231; helo=mail-dl1-x1231.google.com;
 envelope-from=advaitd@mechasystems.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=mechasystems.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mechasystems.com header.i=@mechasystems.com
 header.a=rsa-sha256 header.s=google header.b=j2kehKbE
Received: from mail-dl1-x1231.google.com (mail-dl1-x1231.google.com
 [IPv6:2607:f8b0:4864:20::1231])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CC2F0400E2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:15:46 +0000 (UTC)
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so4854958c88.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mechasystems.com; s=google; t=1797261345; x=1797866145;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iMjP1CapHI5D+D4agfLhbxCUN/vHYzsODP9pKuB+M/Y=;
 b=j2kehKbE0RqRLYGat/mtGZtaSTMMZt5SkpnCtyfRMGff2H3zCaGQio6S7AQvCBXqDO
 oJXAfDcRh74NWT5IDQYRub8Ugz5aIJr1+KkcZB8iTUh9RLgVugn6EYEW7VFN6uHDGiBu
 MRIMfzMUXag8l7GaSyG04PdQMxQYOroTnSAncKWr2HnP0IQNRWprjuYGcTxCD1VefWix
 j4CEpSUL5nVsIIg4m/2UEmTYOaRn0Qa1sMQtAb0H3Sa4fs/HdahlfYvhdf9qFLomAzQm
 +eFxNr+6m/6nyXLX4fVE72TAIWmG71thQVg6hG8xl58a86kT0iSumE1WANKp28jK67IU
 V0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797261345; x=1797866145;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iMjP1CapHI5D+D4agfLhbxCUN/vHYzsODP9pKuB+M/Y=;
 b=oLDmYG/XGb+x29Vc+lOQuioVzZ6jW8Zc2DNFiqCP3Vl+8kPOy88rWQesCLCbljx3NL
 qwlalwo2ynVg65yAdzpQ2brYCvxReOaag5KPzVByP94TZpIxcim5fHZt+8rUuD2DGLH3
 Q7cw1YGbvn/Yxo6c7ZBuwj4NCcP1/1Fm1gCtwJqPIyutyD+2oUqEWyiRM04oL0cnCALc
 jWKC8F1KwCHnCPY3B6aZKkFy5YspDegMHSVsMcA4yz7n772VOlz+D0IId5u+XZAl10+C
 ND3opneIOn8IfUp7qFi/OHnk5vuBBqqlDhkcNFdvhlCWe/Gzb/yObEoYJwJWrl/7SsLd
 Bj/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFTJ+LBTCzpGtquiK41Qu8iSF+9VcjqZ6qZ/EXLc9qxLrLW/TtT+sVIOV8YgIg92oxhcHyLRF0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+jOLMd0tyiKfzTxZtC0EyRRpwDv1zlOz8Q7XYlTfNsRr+RNZqQ
 5SblRnBx25xV6TaUxLW9ezeMsQVe66RpsT64+Xb0htI6d/+jpKCOcu5pSsBuxyw95M1sFL5Wtn8
 lv6kLyJWKWVGTR3Zpx8KL6kHnOkbfYvvAJFP1qwhrPQ==
X-Gm-Gg: AZFdTZd18wSLYXOndqVcskCAr117LCVe33cQ7FhnTNQfnxi8+aV0h/Quw/mZIJHyBhb
 iermoBGf2kSC7JNl5CNxgyLEe59xKehmPw75d1NNx8Xvs6tvRS5f2JrGYE2oVeKB0qISAXVPmXL
 3Jssx2DvRonsWqylsVL3Fv5pXmM5EUPlkD1wtLz4+LEUGok7LlcacxBaAbFjxQw9YyVCSO2Ms75
 IlpdwMHkq4SaHdTdqfhJy3r3GwK8FXL6N1sVTF0Duc2L/uQ4Dxc/9YSIay9OA214gQwvrGVZsbq
 EUhAVWuCcxwipXqmND392YZHE7GvL/AV3SHeryabl/SKwlAk+l2L18laZRKQ0F6d4MFMOL25Va+
 +ojpJ3KyCDQZ7ORPvA05QuExF1Ed9e8bTZlHsNzkotyZVqgdX1lF3aJTH
X-Received: by 2002:a05:701b:280a:b0:1ac:f84d:4036 with SMTP id
 a92af1059eb24-1b621b2e1f4mr5389877c88.9.1797261345554; Mon, 14 Dec 2026
 07:15:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204151537.333228-1-advaitd@mechasystems.com>
 <20261204190844.GA330505@francesco-nb>
 <CAAPs2HRQvyXHgs1_GdkHHkA+_ecEqk2aNC50QQ7HjLBD7gqJjw@mail.gmail.com>
 <udutappwgcetj46ceyugohsgp2532oe7s5woqrbulaqdmzavdq@cflt3twkgch2>
In-Reply-To: <udutappwgcetj46ceyugohsgp2532oe7s5woqrbulaqdmzavdq@cflt3twkgch2>
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Mon, 14 Dec 2026 20:45:34 +0530
X-Gm-Features: Aa3M54r7WSzSP_seoP3GsSXEC4fseFkHw5vLeVNC_87Amghdo13CVzVEeXOFXqA
Message-ID: <CAAPs2HT0RSu_EcbNKmfrNnu2iBySQ3QoEeRr2a+r8M2qcM2uMA@mail.gmail.com>
Subject: Re: [PATCH] usb: dwc3-generic: support i.MX flattened DT
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Francesco Dolcini <francesco@dolcini.it>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 u-boot@lists.u-boot-project.org, 
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Xu Yang <xu.yang_2@nxp.com>, 
 Fabio Estevam <festevam@gmail.com>, Stefano Babic <sbabic@nabladev.com>, 
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xu,

With this patch, the U-Boot dwc3-generic driver supports both the
existing fsl,imx8mp-dwc3 glue + dwc3 child layout and the flattened
nxp,imx8mp-dwc3 node, so U-Boot USB keeps working on i.MX8MP whether or
not the DTS is converted. The same flattened path is used for i.MX95.

Is there anything else you'd like changed on the U-Boot side before the
i.MX8MP DTS can switch? I can include it in v2, together with testing on
both platforms.

Best regards,
Advait
