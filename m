Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78935606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 17:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PKuFuPdF;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MqOK+xvA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 06B7C8100C;
	Tue,  8 Dec 2026 17:51:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JcmaufV3DuCO; Tue,  8 Dec 2026 17:51:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4EB5280F5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796752260;
	b=lRBuHlyUR4z1ofl1YggmLV2XpcCFDcQbkka1cTqJWDub+kuZwrUynTXKTI6LZRB5rPqA
	 Pne6MxEO0qka9F8nXgI2tgAJ489Ix8B1qj1ToA93S9fx4pdzaMEWDwScSAllGvGt2QEKO
	 hyHflxwvC8PM05BGLXSO85DW9o5gJU+wwupBL9E0wPf+MXOdqrZv+W8g5OxEckMXAkuCV
	 lX5bLq5DL/8Royvts24ypGCyxy0GivtyVo7t2VpIc7y3lClsIcChc2h+n9HYH3YV+2oOo
	 MPnNwmDo4Lz3mXEYThh6T9HA81TSecRr2yttW/y5tfLEqUH8Pz8qaaJXtZLg7bNE5HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796752260;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XBzQe4R1YLh4PWFCYsUeNQFQw9ZOGUNZoHaKBlVZhMQ=;
	b=CfvPGiOzAsH6KKOs/iGD1GTJsjZOBDmsAzfrUkZohRAY+hlVkxdn+yNUr93JN27M4h2M
	 /ON0lh2zalGbZY/+xte6mL0UzZlNfTyo7cioT2EblOmahc4v530MxixJEDgKMUxuSKDcp
	 PRTPIcrL9QxDhvhKxVLLoHiq0jtT5EU/Y5+Eu+yxz6GRQee5vKJWaESGB22kFjMHi+nod
	 wAtx7azHUM/p6Xm4URmruBCHIfJBytOgVgNOjh35+sFIROoI6PJ28eoDfoo0wXfYuUlLT
	 0hApBil6raqpQPUhN2LrdzRD4JDwIT+rg5X39oGF2kvg5Mk/AyOZhjwgHi75wi3TZDQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796752260;
	bh=XBzQe4R1YLh4PWFCYsUeNQFQw9ZOGUNZoHaKBlVZhMQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PKuFuPdF7awtBfa2UenxtAtOf1w+HCM7YL8U0KapgRz7NEZnJlSRhBP1MJm9oq0yO
	 PRBA1TPTFKOkAaZmrYn7TzbZbasPuAjBmMtyD4cJLgV2CM91dDN6Wm1AUo7XIg9w2O
	 ufFnTiMBHWFWwPTvdkzB1DdZSRFb828wZiw2DsSYw78RFKYji9mQOdu2flauyzV05n
	 NHfRZyogx9muQH23VhrZ2vadykfhIgiPb6lsfBgUbEKHTXs6DOl1LT7WJrAdF0+c/Z
	 kPq/vYsgTVX5UuOQG3CWqMMfwr5wJ78Mo3UrIpD2zlrDX8OszeW/hVhOyTBBDD4FqS
	 e+48XlerFbO4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4EB5280F5C;
	Tue,  8 Dec 2026 17:51:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 527CC2FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:50:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 43C2E40598
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:50:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xgsJQjdKsL9S for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 17:50:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B240540565
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=MqOK+xvA
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B240540565
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:50:53 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so109458f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 09:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796752252; x=1797357052;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XBzQe4R1YLh4PWFCYsUeNQFQw9ZOGUNZoHaKBlVZhMQ=;
 b=MqOK+xvAoiG13ggwpV/wnPbbPQGk0jDo0aHQjZ8Vbz0onnC/DS1SgvVlkf+r7A9a5V
 F7cO/0+82PI7s82VVopyTVVWRbGqvaRfVq7v4SCuXa6H9TOsI6T4hBdikVtmMtmslQDp
 tu/5l7SHSb/Wj6qDgLki18UhMCoMeAnyFxnq7ZBVqPX1BBrZRivmnPD4nBJtLcE4fUXa
 2FxoSux4YFCqb6JbZyXuioQ57HkBYr38smtBVrfaI+/adpJvVhKcns0WmcblD6Mrbt/w
 4ERCYxYRxrN+AqzVN1/4byt6W/aGuoUJaW9kMyTLej7+yp2CVOp+pim29UucetcdgNh7
 ioDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796752252; x=1797357052;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XBzQe4R1YLh4PWFCYsUeNQFQw9ZOGUNZoHaKBlVZhMQ=;
 b=NQhO4w6+kLCda1bNo9wgcflcNjvnX/2rHsK8JG9H4gQmEPn9vgAMxdK937AjpELIyq
 mUx8Saq+NEcOMmrmBnNJyoiE7s/EctecQbWoj7RH8uLEHUX3DzMCnmyT99OqdV+GwDWR
 YrCjeYo5F2Ih98ZYOWYbFbVzK69LqfIzqBA61Cf7CK1ov47OKCys1bxtEcK7eoWyju3M
 dHx0SaOrdIdNFYAaHYOrgh3glBWA4IUbKlDB5ps/dfAJ8DAKsW+yTSPBnh6ql0cPqqiD
 GjpaYrFOY95pJQLErbotkkcJKcgsLAoTqBFInDbpAcmbGQ6WkTNv8FzB9bajd7gSKFGt
 4niQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG100/Sit5FpPdVLwREBUpaO27Cfd1GrPa4X0118+nbjuKUzWiILMsgoPZ203F6grsVPlA9uic=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGPHdpUtukuDruZEXMo0OHysnVAekyO+SLk3g/6Jm7Rvw1aVbz2
 UajP4GTU1HEd56HmhFpRjtx4fw75AMGO+dUMVECZ6trIjHU3w1GvrbWklLXwQR3QF5k=
X-Gm-Gg: AZFdTZfb31v1Nkxv/zR3kOKyPUj8oLoqhEXue39DSDpQ6U65xuWvOS4u5h0HFgqYq+H
 0BEuULPKoS1eTeQqCGwpEXand8mStWqTZlPjLdAxoyKIp5CZrA8hwsYBsb6V267mo5pxFxA+OzC
 cBjxxSIvb0gzX/whTLTk7nHxwu5CEGlNarc7ACynEZI61ohLc2Il3f1RG2+IR6iEE7Dihjzz/+h
 TJgOQ5yLONlOWwLcWBneBlBM4STb60ZVlkOrSMAwIyvlBfxx8ZJlsYnBhQygBcYFmnkTDNULN82
 LWILNotnwwna36sBdlpN5SpPuvCLOGvHoAoKdqtQZ0SASD7D/cSMpopJ/vEOK4B0qAunTmF+oIS
 PkjCr8qMQbowZBOFAcbeirJ+gqJoQ8c6V8+ERkYIfsEsr2WafWVATMr/9vblOQSdV9XeNUoGMcE
 CQvEKBnph1HLBRqs0z8oF9RZKU/TTW6b2wL1DUcFZnJypoiCfPyEZvtV+s7DX0jRb/sIbqJGxx7
 aRRZRuN6bAxEvR0PfgvgITh6LeTPYjSFnjxomArcgHZQhZtNvp5wnL8Pdz+Z1MsJLlR4dvww28+
 07ldjDY/9Qni0YlK/4v48tF3UGpJ51Y6nT+BlhiUoPiRuSP08/M8/uUOG7Bc3NDDFySH08CtvRv
 RDs+gjGs20fYz6v//5Jpg5fRElagL/vp4lUVRoEVuokNk3a8KbP5ai9VUsio=
X-Received: by 2002:a05:6000:2601:b0:4aa:5396:a792 with SMTP id
 ffacd0b85a97d-4e0496eaa47mr153010f8f.23.1796752252017; 
 Tue, 08 Dec 2026 09:50:52 -0800 (PST)
Received: from ?IPV6:2a02:842a:9e22:101:33d7:2a6b:f6c9:7af6?
 (2a02-842a-9e22-0101-33d7-2a6b-f6c9-7af6.rev.sfr.net.
 [2a02:842a:9e22:101:33d7:2a6b:f6c9:7af6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02885a604sm467891f8f.24.2026.12.08.09.50.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 09:50:51 -0800 (PST)
Message-ID: <743460aa-6770-4ca4-b66b-814795420650@baylibre.com>
Date: Tue, 8 Dec 2026 18:50:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] phy: ti-pipe3: Fix parsing of syscon offset argument
To: Tom Rini <trini@konsulko.com>
Cc: Stefan Roese <stefan.roese@mailbox.org>, Peng Fan <peng.fan@nxp.com>,
 u-boot@lists.u-boot-project.org, Judith Mendez <jm@ti.com>,
 Sebin Francis <sebin.francis@ti.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>
References: <20261208-ti-pipe3-phy-args-v1-1-3ab537f1c374@baylibre.com>
 <20261208174635.GQ3176972@bill-the-cat>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <20261208174635.GQ3176972@bill-the-cat>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 18:46, Tom Rini wrote:
> On Tue, Dec 08, 2026 at 12:55:22PM +0100, Julien Panis (TI) wrote:
>
>> Since commit 6184a9b10670 ("phy: ti-pipe3: Use device API for DT
>> parsing"), get_reg() calls dev_read_phandle_with_args() with a NULL
>> cells_name and a cell_count of 0. In that case cell_count is the fixed
>> number of argument cells, so args_count is always 0 and the
>> syscon-phy-power and syscon-pllreset properties are always rejected:
>>
>>    pipe3_phy phy@4400: syscon-phy-power: missing args
>>    Failed to get PHY1 for usb@10000
>>
>> This breaks USB3 and SATA on DRA7/AM57xx boards.
>>
>> The binding has exactly one argument cell, the register offset in the
>> syscon. Pass a cell_count of 1.
>>
>> Fixes: 6184a9b10670 ("phy: ti-pipe3: Use device API for DT parsing")
>> Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
> Is this a problem before or after we switch to OF_UPSTREAM? I'm trying
> to see if this belongs in v2027.01 or not, thanks!
>
  There is no link with OF_UPSTREAM. This issue was already there before.

