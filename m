Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A58606A33B
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lleYdU2+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZGbNT5nd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D156B821EA;
	Thu, 17 Dec 2026 14:43:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DBKCTCJnteMH; Thu, 17 Dec 2026 14:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ECBB8821D5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797518616;
	b=WWA6hqiTy679FdfXuSDTZzAFFW6Kq+8z+rSdznVC6IL34IXK6RR1eFg2U4Lg2iDrCkMn
	 CV9w8t6e1Idj1yHC6GEh+WktLqf4JJcf6ojRgLKnBAmT29mgPsWOz2kMs7PBYsGVLNw37
	 bcMbjo3GMeewdxwhCG0gb/BN/BZ/o6kToeQSx6pMgBrBPaTah4TxT2hLnytyaAr8jhta+
	 JWyeU6g0kbKLne7lleXbXa3gDzKfJQQvuzUk1E+d65axSo3/z7DuhnbEyHYKnA8g/HSWW
	 sBMjGCpdfC/rUU6W8JW/uxtSg6MzlfhNikThbesR4/Q4IMKRmclVIWfwL+Erx1PaWJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797518616;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cyYLAKfignQhq7aBOKp89CPSY1iZUsCJRjlGfvTxQBA=;
	b=rut8GQWVy01t3uY3S9MbaWcZav8LZg8vk/IzJ71YW5RWkYo/RwXt1iDyDZRtf3sEjgas
	 W9QVpzlRK4PgSvsKUigJmZNVFeOBYIY3UiFmfqhHzulzQUbggM1Ik+FNuBue7cQhYCtNX
	 De/vsb68E+mmtUSXN14KblbAbWzo21Ke+cnWEPiqFmaiCZq4qEZTJexFmXtxGHHswnhp4
	 uYHhgFfAwSsNrdcGOvW+YgQDpVWwwTTRQObdXMjZnOii5x65MJAiv6lMLwdPAVzVtb/px
	 ZhuMIRZtaG9TypJdFrHefDtLo7HQ4XE95iTGhb3cpuyxRtm1bqRJdUrWR/bGOkJ0aIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797518616;
	bh=cyYLAKfignQhq7aBOKp89CPSY1iZUsCJRjlGfvTxQBA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lleYdU2+Tx8KLnQkQOOBAIbjd6Mk4CXgY8by9qxWMb0LDr6Df+tJhwZ0QlBzxVVV/
	 zjqBsaOF017m5K0WHszSc7l9wT91G1dMl062apxNSagV2ug9jlWrwaYmsz43tgovG2
	 kQT9mcMgAjhevySvPAcdG+B5/kNGbENo1m7RRj9+7vEtdFq3D1pUgj2/Wgsekdgl4S
	 4V+Gx9iRyqHhfYzzq0DvMcPNuN4iVVwmxleXrDF1UhOP+iYnapi/30VHh9NEm5MAJv
	 PW/6jfbZgI1+2ICKjTK0s4Lm0K1/0H5TAMB4XJ+mUeTG1ckiVjiONT219VFhVT8e/8
	 t6gwdQEC/nmyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ECBB8821D5;
	Thu, 17 Dec 2026 14:43:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 42105105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:43:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2738240CB0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:43:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WL30eXqkuCyI for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:43:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4CE0740CAD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=ZGbNT5nd
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4CE0740CAD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:43:31 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-6b1afdf5196so359645eaf.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797518610; x=1798123410;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cyYLAKfignQhq7aBOKp89CPSY1iZUsCJRjlGfvTxQBA=;
 b=ZGbNT5ndToJeLJhoBfxEBrn8iyr0DAN6PhS7RaUb7GPKL9tcvjAyiRmfh2cC+AN3hb
 n0o52Q+l3ToNL8sBuApOg/MmeddgWDXOpj+maP7w1Qm3I6HfZn8pj/luws8YakPx0pUp
 2Td2On9I+nkMR4xfiwPh/3Q9WtE4bPk6ip9GdL3bn8xCBLakRSoendLcv9gN8z39oW5+
 bHAFcYij9AEyfR4bXCiQxa2JzmcZNFNAoY/06A4kMyV68XOEgFubZc5UWigMjv8aoFFY
 yZ/E9UCK1/34MatCCPAwgzd1T66td0MxPrQ9dh5GkEQpeEb7iZFNyMR/BXLbp4j1Jkre
 FiXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518610; x=1798123410;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cyYLAKfignQhq7aBOKp89CPSY1iZUsCJRjlGfvTxQBA=;
 b=afUilm342aUE3wnqJAilWL+0JzQ50inrWzYXusJSgf7J48oByJY4ptRnBWq0XP+whF
 pn6q2YDoAcFvIandkvIIPVF+gPWjw1XxKUUFmnUOTUCWwO30gZGxLjWzxabpcOnEJzvp
 SkAx9kcViWq6avormpSPuGY7PUOKNsc6G0K/Us0BnrPtszE1UjXXQ6SkUm6vXLx60pln
 0dHmq2VwrckX38Cx/1uBMn0Cz91cA6FoU2eHd+EkilQPw7qmG4MG7g7nxzUIfy0cBpTO
 VQHi76Y8N5kq34VHc4mDDM0z86SqdE6qxMbjC9U2X2G78fhvNhFzZ3jOHTn7l27wx8iN
 lHXg==
X-Forwarded-Encrypted: i=1;
 AL+hErGAmeBkexkZ6lIEfWjwtGx4Tm3Byd4r+m2l5V6BS0up2Vz5T9hfpb4bcZhu9DuHSs3MSHsE6dk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uENKfh5nzWLm8gVRf8Opk7INXnotB2Sv6gkMeJ356GJ++t2ar6Q
 EtkYLZYzlKKvqY6vdTSJM/X1qaPK9SZyoEYC/ydjOM86eV36b4YaW/3zOXkA09+ReuI=
X-Gm-Gg: AZFdTZcR1nDo9+mGS0v8s0WtcRPAr6vTPSPdX7E+Uty1t9GaNUBf6emxGba6KJ8dxeb
 f0CZjc3B9QAbrV3sDHzsovkI3aLIb7kNRg+4Ahg/cnRwubRReRploowg3DJXa5YGsLM/q9NMwIb
 o3jq75ADs07PPBEumKzCdz6L2Qb8kC6DT8szZhl4zJrXAXACvV1lAJv1kN0Aqygt0qhKhs0HfFL
 ASnVaJO2LiTjpz11VTDsWiENw0F3ENVeDZjavKP9yfl6WS+DYILRUUFtD/5HeHOQ4zjg2uKtWvH
 B1shLno6L/3hMoRt1nQLQvUuAJd9FOZu4zY6J4kszYCdYRuBrJAyxSR22G571BZ/DYdc2LeEPOr
 p0XcA3Eim5729Wy0vE6dA3y/6ZQrBuTcSmnvNdstEMNU2C7yDCPYry6FpmS/y787xrMOnEqrFUf
 iWem58LHM2do6iths/i8BSDoFr/5rOtz1hejCPZuVvjWpMtLMixJ8kZYogxdRBObUoDrAcfL8ox
 lBFv3vqElk7Eo006BsUs3nLxlv18Px/jGqXa1mXjYcpszelkw+teqPy3n8fCBKsW7Utr6oG2R2d
 XChFpV14m8sVD6TUmcuNSSZ5IqL51GvTt/HPgsiF9i8SNFmBek0Ke/fhf25WgBOdnG3O1R/c/xx
 0G2zrc5JFj9sO1M1C/cUQk9q9
X-Received: by 2002:a05:6820:80cc:b0:71c:602d:16f9 with SMTP id
 006d021491bc7-725d8137383mr1178052eaf.86.1797518610428; 
 Thu, 17 Dec 2026 06:43:30 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:9bc3:ed8d:d25d:3d13?
 ([2600:8803:e7e4:500:9bc3:ed8d:d25d:3d13])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961dd837sm8542299a34.19.2026.12.17.06.43.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 06:43:29 -0800 (PST)
Message-ID: <69668a11-cc0a-4b33-a9a0-d80cd975d9f2@baylibre.com>
Date: Thu, 17 Dec 2026 08:43:28 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] pwm: Move duty_ns against period_ns test to uclass
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 u-boot@lists.u-boot-project.org, uboot-stm32@st-md-mailman.stormreply.com,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>
Cc: Tom Rini <trini@konsulko.com>, Cheick Traore <cheick.traore@foss.st.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>,
 Thomas Perrot <thomas.perrot@bootlin.com>, Ryder Lee
 <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Julien Stephan <jstephan@baylibre.com>
References: <20261217-upstream_pwm_fix-v2-0-aae71f38a9cf@foss.st.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261217-upstream_pwm_fix-v2-0-aae71f38a9cf@foss.st.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 8:39 AM, Patrice Chotard wrote:
> - Move test which ensure that duty_ns is lower or equal to period_ns
>   in PWM uclass.
> - Remove this test from pwm-stm32.c and pwm-mtk-disp.c drivers.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>


Reviewed-by: David Lechner <dlechner@baylibre.com>
