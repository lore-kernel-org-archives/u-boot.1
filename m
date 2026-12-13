Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5081A606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 08:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=an340mqq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I22pgnjg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A916409E2;
	Sun, 13 Dec 2026 08:22:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T6b1yYFitCFi; Sun, 13 Dec 2026 08:22:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D65240707
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797150169;
	b=JnCzD+6wZRlrnlAshZ8X41vkiW4Gur3SwbCtjGsvHd4+Kf55XjdmstIcDUpbUFS77BW+
	 eaB+1Cgi3yVhQ/NcccPbEzBhOm43Amj9+ifk1YMPWkcPHDu9h/UPPMr1w+0w4ePO8rbdO
	 5T6p3DVkspWuBtOAgxnKoYP9eqFgPGtz2515JJLyg1oXt7Wolc1I78cZBeRwJVaYk9tEn
	 a6aGbKt1kXgaUDyRxshazbjyulG39I2JwXILf5d5I1a2HhJqNuV9COBmdBfCcnlRlQRZg
	 rhxLBkmCK7V/N3HVy5C9V8aqWsX5lfz4IEXDahPAcjyloKgpPiq7vNQassKmY2s6RXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150169;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Eh1zndK5PCrQGIFaKV+CD/+4M1NweCa+cc+cMyqU33U=;
	b=GtH1xhlv1CDk0zlmHwHmFpAw1b8mFiICB3F0vGat0JkWg9dQIWtOuwi1k9HOxIpUob/c
	 6RjvhYP/dkcIzA4FqTpz+VyEc4xPuf0uA4M/ANkWDiZwyc7AQ+AomrHiQ1eHpMb+WbyUU
	 shlSdvLEvBAW5Y0ja7Co26eEDxLBd9Rx4n4l9S91GV9uYw2d4hSxFrbVgOWfdxPeu5HTO
	 AxhQRPrZ58AZY5Uw4g0dx39IWb/xKxzMvXU01xqgB/LKAytI7A12r2q0Ai2AZ8edH1LSg
	 odgnkyC6cv+Cl0mTzPfJwQwyoSYItPZzEZOygviH93NFBYJF0FGpMc+uTA+YJvsGwsw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797150169;
	bh=Eh1zndK5PCrQGIFaKV+CD/+4M1NweCa+cc+cMyqU33U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=an340mqqprh8iDg43QWxnPOtA2fw8bVJdxeLZ2elbbudZKELzRJfi6KdHl253hnr1
	 JjnCL3Zj9nd5eYbX5cxPFMVAkeSFdEBHCwBnXB2gTsBuVKdKW2vHBPMfkrhnGaz7Rc
	 K+oDGWdjWhQoOQCy7K8l480xMBG996iKfnqxzMdTx+xXJtFlSUqm5e74oZ61prrMTG
	 anP/jP7lPgFhLsYI/UtO8X8MbGHI8hzb2xtzrJQ4h6gOoziMrkurp1CuE97+1ojBdZ
	 5cGmCCJpm6yJRbZ4YIk3OSJzwNpELuDZGshLoERDRTDMmIFFEbZwcDWLHpw7HiqHbP
	 og6PWCSsQoctw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D65240707;
	Sun, 13 Dec 2026 08:22:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 225F2364
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 08:22:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1FA62400E6
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 08:22:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jkPLg-R750eu for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 08:22:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 20233400CD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=I22pgnjg
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 20233400CD
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 08:22:46 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso842211f8f.2
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797150165; x=1797754965;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Eh1zndK5PCrQGIFaKV+CD/+4M1NweCa+cc+cMyqU33U=;
 b=I22pgnjgYt6WqejpYj1CW1upWEubDvX1XGWlwtAXJcnqNRj4ukY3FbiaO7kR1wufCb
 8EFcgy/ffvFND2nMx8dBQafaCX7H4u/JKYDlFxq89Di+dT0qFRKE5wBIkOnNNBM951s/
 5dcQANC0HNtpxy6Kjc+57ZiUGL1NN0lpoS34qJkHNP477cSPypL5e9zdErBPU4lW621y
 GrD4ybl322Vm4OauQXmFrw2ZBY33aUeIhONqPiTLpT5ezKp8B+nvgbbxAOV7EDKgmyT0
 DNx0fG/TuKaTwJCm8coyB0oUIh+LgxcyYEwdH8djVwukd5UAYKrFRBB1OgfsG18EfTxX
 PpWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797150165; x=1797754965;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Eh1zndK5PCrQGIFaKV+CD/+4M1NweCa+cc+cMyqU33U=;
 b=LXXHjXUYjLsTVlTyRhxMXi/X+RtM3cSsJV/POdSEmrS6gMpjDmOjV59o6nKvJ9hut+
 okA1+jyp5mDlUDY0udbvPR3YI2JMBJoNuSbU6fNXS7IGWzBcDjMdly05ct2HHwNB+whB
 l3FG3gG6QB9/51MH1qU73u87sAiYvlWIGqG9Z6wpVx9uBuR0OzsZ/+lQ3X37ABU0EORh
 f2+Braav5Ab1PFuBssn1+N1fgeQlNcGjKqu8GxNlhpwIXGh+atk1zcN50MYbFA6Pv4BL
 lnVF2T/HU4Jwb5nZgDbPCAdkNIQsZmeqlOW66Ln+KyyaKQPp2CTWyqdk7Dedb8gILkh7
 66tA==
X-Forwarded-Encrypted: i=1;
 AL+hErHmbP2NPFqhkOSs8waqFGy/yhH7ZvAf8JbL37BiKEEnvvmRnncwxyFqhigcTK34iP6fxlA1knU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGv5xcHA/bVMXvEU7O1QEcqZpbE4v2X18uhdF90QYv5Ss4koxhw
 t0XV0Nb8usnAi0VXNh8Q3IfkF6WgEURESkj/yA1ImXtBm8dYUjFh556b
X-Gm-Gg: AZFdTZeRNof4pqGBgk7MXpw4RsxLNkPBcbX+ceKKEC9/8seGmCUaz/wk+vVRlc11IAb
 554gct13POXx/+qk5DAU38EC/OehScVsxz7ZxsDWHeV1krofu3nKPChh4JIqpnmqAuRIljqzitu
 /bU6Qz8XOc+bIWZaMa89xiP8Ta1IZgbTtnhymPpKTUd3gW5adoGq3r94X7mYJ88VEmr3v23RQbL
 vtWO7ZguAnrmpmWACeDHcCKiAwA/oHaM2whj2hgSAmZvNdJV4t/tv4w81x8wZKhr1X6yJ4D8Cha
 SMwkGB1f7/dQ/BjqA9qbu6lBzDKqOnwb/1tghaZEcuGeK7CQZw+evrTcVAXcAvvz2OudJ+krkDQ
 TZxONesbQpuSbc6fowoO06OvkLjbVZg1os0T8DEsZAjc8H+zSUPwpveyc37QDeTN7EaM85VR0C9
 RBS1ort+LcoznXn3pNt16hj0b8P37f8fDPMOQx6abWCxW4ZvFqGRD9Om1WjMXz1iEM5g30mI4Vo
 tJaTJtvaqKhVE4ORMeIWq5jrUyitpPJrZ8+hSwRZfYDvFxnORD23cAXELQcBmc5LB7NSE1TjGut
 WlZ57+x/QwBfDY3Hg9BD2879z8el+rUqfFo=
X-Received: by 2002:a05:6000:2308:b0:4ba:e268:831a with SMTP id
 ffacd0b85a97d-4e4e36e3bdfmr6825914f8f.6.1797150164646; 
 Sun, 13 Dec 2026 00:22:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d82f1a9sm2344431f8f.59.2026.12.13.00.22.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 00:22:43 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>
Cc: Fabio Estevam <festevam@gmail.com>, Lukasz Majewski <lukma@nabladev.com>,
 Peng Fan <peng.fan@nxp.com>, Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v3 8/9] usb: ehci-vf: enable the controller clock
Date: Sun, 13 Dec 2026 09:22:41 +0100
Message-ID: <20261213082241.3926462-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <1e520367-7ea6-432a-8776-4adf15a040e6@mailbox.org>
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
 <20261207171029.3605814-9-mehmet.fide@gmail.com>
 <1e520367-7ea6-432a-8776-4adf15a040e6@mailbox.org>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 7:29 PM, Marek Vasut wrote:
> struct clk core_clk; (or something more distinctive than plain "clk").

Will do in v4.

Thanks,
Mehmet
