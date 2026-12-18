Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C30606A336
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0ekf/H88;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=X940ag2G
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E13A0827BA;
	Fri, 18 Dec 2026 21:59:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hCrJP6-HvTUn; Fri, 18 Dec 2026 21:59:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 489E1827C9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631182;
	b=RDyPNmXBVcWVYVBK85mSSybEZt8huCWZNzbevzFcnYHZ4FNSptlLFSct9VtlDQJS0k6f
	 PPMWfOBUqzBNbeqna6UVhlv6g2d3nB74/spfMk6BDgfJRZCM/wcw65rSXIvLn9rHxWbQG
	 ZmYeO45uzbw1EeZKrZ+dzf5NdKUqcbTnv7puZZGgy7r4ieHR5I0YtNUPHunu51U6d/I16
	 bO56qTAynYuDnQ2yrpwE2QYlSxqA4HfeO/KXBFzsFHqpzk6CV/7zhx75LF4X/TWgNre3H
	 cydhEppeaaklxmdSkeDTIMlrPae6FWUrxeOn93FK2pKHeuUtm6xOsuOap8V+lKSwDyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631182;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5HMoCzIuagxarWVODtb7E3dTBhGTM3iZkQIN1RDtVV4=;
	b=CL8AqgvwX3doWI3nFoz/WmjWR04dFhjalzLzODJlnJQBNvI5PDKJUgR/qXZn3NNBW525
	 +G0/ma9Hy5n6SKs2ILLbnFRfgnDoGEAQRzEyOwpdV6E0YGGpV/VNbvqUd1PgTP04jz4eL
	 MNMRA/0o+mdPyUVnq765Gn5Q21DArOfcODdwakgXP6H5k21RSFT/E3hDqoORyrnRtENoy
	 yQEzdxs1mFcw2EWyKvHZpFABqwsOEHJ7pKYeECECrsh5i1MbxN60NzRFW0XJ2Dr0gg3qN
	 b2xbh1MgnwfVPhCerCf1PN1xcxeNSe9mtu2IvS8Nj4nL0IlkHMfBFGTdosvNdVyCXJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631182;
	bh=5HMoCzIuagxarWVODtb7E3dTBhGTM3iZkQIN1RDtVV4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0ekf/H88Zv8OaJCN2Nv6L4S1M5KBptqN4DtO/KxgH61aO3fA1rCr6lx9QmyAgpqfA
	 iqLXZo5L6Mx7+2nTCLzoU6Zi5QPkM6HJSAXqyPkwZWSGmcfHgIz7Lg8KcXB/kssCxq
	 28Aw/JW/JbKyBiXj0YVDSqxLlelv6JMFpYigXHzQDY6eDQbgbeqW28xVJF+btdqCas
	 8gsPhBoDwaAV5rkQJcpX4OKvd9f7UztTZYtVW693/R2vwkdOaZYn9Ffm4HCJj13Spd
	 QWqcJ7DbkObrgl9qI6BaGXYZpQ4P6+OwuY3O/EqRzwz3WfxvuB9ewWVch4zC5VUKzI
	 ipBe09xacwM0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 489E1827C9;
	Fri, 18 Dec 2026 21:59:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D0C39DF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:59:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9AA5240D3C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:59:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ogqcUJF-Zpad for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:59:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E665C40D60
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=X940ag2G
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E665C40D60
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:59:38 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-8643d4fae53so950265a34.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797631178; x=1798235978;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5HMoCzIuagxarWVODtb7E3dTBhGTM3iZkQIN1RDtVV4=;
 b=X940ag2GjOcmPUnJPQYzrYQE0ckro6UMe1uYGzxRkEjpw3ePXVsERrv8X7+TE1W/ms
 rb06ZcsT5RAw2lRuyaNAlA/pTx0CYefSaivfKi9bU/JNIS2RBISRBOqna5SD+qX1sWhM
 n6bDtOjAwsfT6zcuj87Yvi6/3rY7wnZn5Dgf8vRWQng5xRO7dIxeYSF7ByksoXcdV1kI
 K7Ph8giLV5x4/Q/+QEFIyVxZUQUIIzFAEvNh4+7ai6UkveDn9h8kE9jaKTe4Zu4IsOaY
 0B+blBV9v+/exytCufZJ6D7pEqPfi1W+O8lGWmqqC3LXtlYnWuIh0rUtUhgyCzdr/3+F
 Y1PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797631178; x=1798235978;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5HMoCzIuagxarWVODtb7E3dTBhGTM3iZkQIN1RDtVV4=;
 b=aKUszPy58DwB9VdJe9hy428tCu/hcSQchLFHRajKfeek9xs/xWHFdq157O3LiVVxZp
 gntDFu9F1QAyhh3uBZijjFjVwH205itHxQniMGEdHhG4fb8DgFtP7htg/bJk7gYkF2mN
 KFS6aYSkLFcK4C9E1ieNv6d4oVrwkBtAu9Znru6JJxX6Erdkn1GUk/nOYXkQml1sqVax
 1q+0SYdf1JkYQ6lNTOBxq5xxZ0gVVHhK1GDQ8ffA8aNS3lizgvQ1Vjct80JF3nUHaVpE
 ohIk/pJOgiaANCw54hoiWEwv+ilOPp6waRYdPLc+U0Q0V3OsDLHY2BqTTVtlGwPMhouY
 4ilA==
X-Gm-Message-State: AB4q+uEw6I8z9wVyoFzGhRrZ+TUjj5MeggDK11YOUVmqHahJmfGCOZ4T
 cnW6f930dirj/J9s2MQYm1uIJu+NeGtE2zL+U3Ei3CHZ0ZiUanT5XrwhXhhQ98Wcp7CRNcPulmt
 rme6VF34=
X-Gm-Gg: AZFdTZei8h/vjHV+FX3rG/g0RHv5rVguAI3/B7LjOdEFYcJdJ6qR1qg2IESR7+/uUip
 wYdy7PXnT2hQFw4+ZahqEIKkfi/u1Rqf2ZQ8w5/C2VTK91ApMT0WKiGsXmUffyYe/wAqeMP0yrK
 0VoMYH9fAkj7IQ3UUxjUzjqqUlQgye61rGPoQ2YK0S/z+vh1hJ9MJ025FQmFZfYoB1EQfVy44vz
 NLl8FF/Yl0iMvCwVTBVRTadU3DWsgX8acWEMo5nr0lfA47WmYUQYKFkEolHZ3TyS1kJotXLO8bX
 bFiTlKPhoWPqRCmcqRcxDh4MVHdshqFARwpf/mbeidQFR/9cWHqwk4J1pXq7bhKFYhaJv874NM3
 Xt/rGM+AyRjyN9E/KYyDGpeGHRaqgba2nMHO39sTzteBnOYAqShaWDvf5ymd5FXKhAMTnzLRK9a
 HDx83H8SZ7NyvzSP2+5JpNVJEEcDKFAEoexaOMbiYyzbtdj9FaYtelCFqsJQWDla+jugz/zsnSd
 4mQnjv99kUlgJk2tgLms2MM3tmvmDbJimhvQL+6d/V44AgPL+8L5m12I2MNQO6S62PLushzzeRq
 L37AoOPTR6AjUxedfMpU2NXTHAiF9Q05SuD6HGtk2NLaMh5gi/6MPSA=
X-Received: by 2002:a05:6830:2b08:b0:863:b020:b1c0 with SMTP id
 46e09a7af769-8664ba68460mr29018a34.18.1797631177928; 
 Fri, 18 Dec 2026 13:59:37 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:acae:9385:7eab:d88e])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961e0fadsm13312142a34.22.2026.12.18.13.59.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:59:37 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: u-boot@lists.u-boot-project.org, Piotr Kubaj <pkubaj@FreeBSD.org>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>
In-Reply-To: <20261202104912.28308-1-pkubaj@FreeBSD.org>
References: <20261202104912.28308-1-pkubaj@FreeBSD.org>
Subject: Re: [PATCH] tools: mtk_image: fix image generation on big-endian hosts
Message-Id: <179763116944.2113561.18153856030069149099.b4-ty@b4>
Date: Fri, 18 Dec 2026 15:59:29 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=344; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=2DHK4CKKRfKHu8okVNuBgjmWoVFrfrexWCsPfb8EU0w=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrJazDkdf34Bg5cFAMuYiyPQgQxWF47GOM+g7M3
 p+eQ7aca56JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayWswxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AaiMH/18BoKFcjz5EpbfsPlkfjrJaBdXUfaNFhWEwvpb
 Oays2q1FNPXhLXanqE19u9voMr1DCXs9UupZoN3sRccAsUqSFD7tSghGxzU4jTLsahOwrjlOlEK
 xGHbLXaasx4U2scZkqHVKTMna1kKbX+Aq8CHero4YERp4wf6pT3KpyXDJ5dhMiMl0C/uJrBx0Nc
 CnPr+CGs+hEt3IOCTodohdAEcckEmXXMBKQ18b0HZvZFEAqFOGwPu1J9D3LNeK8a1F7oLnIr7CU
 AxnVd8suUvOJu9DXAVRm2CuC7a5MxV6nnKikzwimxDddSP8HmqBkqHRQbZ0BAL8QOqUMPlU/WcA
 D4o8=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 11:49:12 +0100, Piotr Kubaj wrote:
> tools: mtk_image: fix image generation on big-endian hosts

Applied to mediatek-for-next, thanks!

[1/1] tools: mtk_image: fix image generation on big-endian hosts
      commit: 335238ef9bbf3238df094f0bd896f9cea9929b88

Best regards,
-- 
David Lechner <dlechner@baylibre.com>

