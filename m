Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D38606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 17:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QDTAVkkN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MN5YvIZB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED1EF6060D;
	Sun, 29 Nov 2026 17:15:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y42f2JNDd2IJ; Sun, 29 Nov 2026 17:15:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E7AEB60601
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795972522;
	b=Jsf77MWh9eTiIvwWi2mCH8pxFPeuSMsJBlRQwMZIevQVBPyC5xxnent+sBYf1JtuOZqi
	 LsikKECYLQFLrG45w+1zk4sUf9cyyZF0qR2VNjrC/yxFOPogoWQyzFucpg3eyalzm1XlH
	 ZNCqOwu7Io430f1zRrYAnr3e/MP/2M/jL9h3IQTnbgKoJuVBo3Ix4wascCvI8Nxf/JXtv
	 RoLLDUev/ICPGboCMEOdnp3FPyLCLfuWp0MmF+WsVsi7p3prTIsTnLVJ8356tWSGtMbQc
	 cQUJuvQNEfkxHBpDxQOURCgWiuaMTSuE6xJwY6FoubKLzqazXgzyRkNV3aVGmJtVZtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795972522;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=q5GgPL3RzXmuP2ttE97B9uRkA9cQgFWsWvn5dFl8mPk=;
	b=XaLQ92au5alw0tLY35LQg6S2n4p1RavZadKM2YoI8mvNbRZq/ADD5mam6cPFI8dCHXet
	 U1rZ/JodtB6ApsHUTUA1sb9TX84v/R44tYjhlHFoq51E/4cPYwXMb5C0e9zRdu7MmNWtV
	 cXspLG+/D+oBkmKVWicVmhPXlbqMRa7r4rEcEmXBCxkcK4fo0XKs8bUNUs4Sjl/L0Cizk
	 yUWDTg9tZWAH0p41uW/Cyy0K/DrcV8NwujNGdXwzcdmNNYaacYnS6HnvIJTzMMz6dmqrY
	 O1OTqWDF+0rkGzbl56GkirsIhM1kmGW92CjIiEBp8yI5L/5uvHZ9NeuENA3DjySfFqQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795972522;
	bh=q5GgPL3RzXmuP2ttE97B9uRkA9cQgFWsWvn5dFl8mPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QDTAVkkNeiMTTAgtzeuyguHO4JoHMvpr0tEZk5zJX6abuVwhSjnXxFAHBB3zuzd4k
	 ZxCj5mNZNmcXw3VGLz7hZTKzJlcP/VIbIevpH5eYPBAtCMt5Z6YXCH4sRAHLM71lCn
	 0qEEUJWUofVQRRN/LRJgXnrMl6VvHpKaLKgFixqd4soiTi2kunjKHl12ZaKIeuZP+F
	 8N58Ei583KTT1WQi79BuEE3ylEjvjbp7SWQxm39jHWl6hwMlLK520F4U89VmMtepwK
	 QSVr2YDcZ1L+0qXBYwsCi+yLcfVOynxn3Mv9EBZcrOQo8BYvQ9RpBUs59C8aPJ1C0P
	 szic7bcF7B5Xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E7AEB60601;
	Sun, 29 Nov 2026 17:15:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E3B049D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:15:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 801B480AC4
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:15:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uvOKno-HLUfH for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 17:15:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 93B3980A96
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::136; helo=mail-lf1-x136.google.com;
 envelope-from=indrek.kruusa@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MN5YvIZB
Received: from mail-lf1-x136.google.com (mail-lf1-x136.google.com
 [IPv6:2a00:1450:4864:20::136])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 93B3980A96
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:15:19 +0000 (UTC)
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5be3ed646a5so4114063e87.1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795972517; x=1796577317;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q5GgPL3RzXmuP2ttE97B9uRkA9cQgFWsWvn5dFl8mPk=;
 b=MN5YvIZBWWpCUKfnml9ybrRapiWftjkXvWd9CXVRniy0iioosrmdhVySH1qnA2KWeJ
 ebblSJrFB4aU1nY15IU7rkCAUg1gpC7LdPmQoSw8xbh6eiBCiE7vbnmUU3D8nbYsjFYd
 nr1qYxk1Z3pbOGf1TXldoIw6C/hkcgcEr/lWX0NGnWUv+PuJtB/Yg/OBRqhJbxwZHJk0
 jtT3aauqm0Ou/K6sThjqJgbqH21pBaRrg651AQxdBnXeCvM87rOecFxTfxofKoMDmm0S
 jjvcrceRWBuruxkBqrEakbDLtcoFiDhCQq5FsiCwvLHi7GtyfMGc9cnwUwHhhzU4CA8s
 6OTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972517; x=1796577317;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=q5GgPL3RzXmuP2ttE97B9uRkA9cQgFWsWvn5dFl8mPk=;
 b=1w/RvMp2Ojsj+iDaLqkXQB9hI7zTUwNy3nSvynLUbX54Bd3TcXRaSmFyAbhCCAisIO
 Mms6tAPLCORbQ85BNj42UdUdX/PLpXv7Q4saIY2vv0p9+Oa26s9wXfZ/fZOk2MvlqJfO
 vtMBd1O9Lwob6aJAc/REYD0TMXZtgDuSlfEvHnO7Nady6OvsQzD12HPlFr6XaLBq3XDa
 H95GgAd91q3+mXl11BJzjJm+lMyAyZEFNMxZnnOpdLvjCa6VkzcppZMC2vHI4jJ2E4CK
 AGVbMRMIBSQOj765RIu21ar1XJvCc8bonmKCqIPJd5pBDJZErvZhZRe3MYY4hN3VaIGt
 l+yQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFOeNoG/eVNXPAtFLu7bQcSMO0wS+TD1n0+uY/nuDyRRJKZH50HR+aR+wJ2ySV9YZPwsA9Tj5M=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8/PVbkNR3q3xg+LVj8HVCha55QQUD6m8MRM1foCJDsVUf1n+Kg
 PUMqiexUEAcjgLCwojArsZmr1l5/rmgCYUqIR8BquSyY4dGKguhK0ZnV
X-Gm-Gg: AZFdTZfpg0PLGh8ctFze/3+Kk3R4dwEZNKEi9iQFZ11M50dhrWNu/CIQmhkzAh6gQaG
 k2SIbeq1S0d2OvNoANm+w7dMAY5WpVFf+nc8oRgIyIE7oEjVtUly/6ADEN5xyglzD0wpBFksN4x
 TwFo2XBzuS+QNwNwsoTQbZLeFuSltAnphbKMaApsde16PuSQVYmyoTHMYrh7y5CoosF5tvNubPE
 wYFyGEzh5ls/wx5ZEIbtm1kWa9beGFXc5ukddBS9LYtLbCmjUALjCKfE8iKtwjl1FLRTj6e0qyQ
 UPNmJ8FlG8E6LGvvXMzpnKRMle5RebmtCIAUJz/0Fs3QLviRaJBWqI3IihpAxNZ0g6I4LGHaY71
 0/NHi30anmNVV6ARJwD4WvKHOn+AJ6E75KmWRG5I4NLfdQuFUiPaiMlYCnW2byvAE99VEF2A3aZ
 ceRb/nSgYiDiXV+UwF4BdZlqVcYhkjFkQ2eRYgyMtZ6WdgEKVBGaNoBbje65uXJuCozCQVKR+KD
 URyHO5QPrCu6f30I7IOXbO+WrhJAksbtUN1rZZuxdOtBDz+iGJdQXukdPlRnmDKnaZymLocb0rV
 i2Il637LZZqNgk1lUPxixDBt+eq82gKmVSrWSGYAkJzYi8ZE7b1smlN4ULyaBU35muk=
X-Received: by 2002:a05:6512:2308:b0:5bf:dc0f:5f07 with SMTP id
 2adb3069b0e04-5c1bc7bd116mr9346450e87.20.1795972516711; 
 Sun, 29 Nov 2026 09:15:16 -0800 (PST)
Received: from ik5070.localdomain (82-131-69-225.ip.elisa.ee. [82.131.69.225])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c1bd0776edsm7929126e87.73.2026.11.29.09.15.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:15:16 -0800 (PST)
From: Indrek Kruusa <indrek.kruusa@gmail.com>
To: Yao Zi <me@ziyao.cc>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>
Cc: Indrek Kruusa <indrek.kruusa@gmail.com>, Tom Rini <trini@konsulko.com>,
 Han Gao <gaohan@iscas.ac.cn>, Kongyang Liu <seashell11234455@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Samuel Holland <samuel@sholland.org>,
 Andre Przywara <andre.przywara@arm.com>,
 Hiago De Franco <hfranco@baylibre.com>, E Shattow <e@freeshell.de>,
 Yixun Lan <dlan@kernel.org>, Raymond Mao <raymond.mao@riscstar.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 0/4] riscv: consolidate the T-Head C9xx cache operations
 and CSRs
Date: Sun, 29 Nov 2026 19:15:08 +0200
Message-ID: <20261129171510.181175-1-indrek.kruusa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <awcZoxsOHvBdex9_@pie>
References: <20261124195237.692679-1-indrek.kruusa@gmail.com>
 <awcZoxsOHvBdex9_@pie>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ziyao,

On Wed, 25 Nov 2026 17:23:47 +0000, Yao Zi wrote:
>On Tue, Nov 24, 2026 at 09:52:33PM +0200, Indrek Kruusa wrote:
>> This series consolidates the vendor-specific cache operations of the
>> T-Head C9xx cores and the machine-mode CSRs those ports use, and
>> implements the whole-cache operations.  It is a prerequisite for the
>> upcoming Allwinner D1/D1s support.  However, no definitions have been
>> added yet that only D1 would use.
>> 
>> The series adds arch/riscv/include/asm/thead_csr.h, with the CSR numbers
>> and bitfields the T-Head ports use today.  It also adds
>> arch/riscv/lib/thead_cache.c: the renamed thead_cmo.c, with the enable and
>> disable functions taken from arch/riscv/cpu/th1520/cache.c, which is
>> removed.
>
>This isn't what I'd expect. I'd prefer to have separate thead_cmo.c and
>thead_cache.c, and also separate Kconfig options, where the earlier
>defines operations based on XTheadCMO, and the latter implements
>machine-mode-only cache management operations through CSR.
>
>A strong reason to separate them is that Xuantie cores with these cache
>CSRs available might not use XTheadCMO, iirc Xuantie C908 is such an
>example.

Yes, you are right. The C908 core implements RISC-V CMO rather than
XTheadCMO. I was not aware of that. I will rework my patches and will
address this in the next version.

Thanks,
Indrek
