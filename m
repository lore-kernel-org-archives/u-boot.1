Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F70D606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 21:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=moOP5ZrC;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j6ujoOW/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D20A86E56;
	Wed,  2 Dec 2026 21:21:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aw_jToAOaBeV; Wed,  2 Dec 2026 21:21:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3C45C86E57
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796246491;
	b=h63dI6/mZ1tAoIJAvmVudPIJiVAuCKJzOKLVNKUs5vMb6Xq9mCt8r6yK90f8+Ymx0y41
	 REBf7h7WI+vdIZfKWdcDmk3DxRBgAeSxWLfqhe/yquq1OhaMgFCGMKq1oeu9oQzC6mp8a
	 M1mE1MK+WamHGckFF09DobVQBppzieDePWb7w8N/Rzz+6wEG24wW7TNGzywQmjpx7VLsa
	 qSHe7JTy0SAS7TPDtjlJpIBnzVdGo9Vl7Y0tXRFhblVdPlPNHfYxTFa8Vsld5FwW3+1lM
	 b0Q4MsxNoYwOC5WspVSjrFxwfZed/5suqKQ0b9mNobZm6I1ZaXc9NSkqk0oCVGaT8GQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796246491;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sglbh3f8dtE8Vn+EMaIeyES8REphxMbRpVybxRVdaqU=;
	b=rzws7NpMePCAyvz0UEIhvYpPcKca5259HTXBr0x0fkLhlPMDOtwtaefUKhnfPodtG+bJ
	 +KGrtDKcuiMwretEJQRUv9NyCVmwl3+QXQXlxCuBkkfA4IAH2Gsrf7SYvzmOlEpXOTFRY
	 lMnQojEaK+veBaDEjhHcr93Jji5p2dslm9lKkFbGdLMrMYhSaN2NkPgiVy/heR9WkCWcB
	 l69F7fp8tAAIjhBrlDZkQlfaYVdbnL2gbbctwdzC8SfGL8GGwYMBN3xLl0SiGBz/cjuCY
	 /dE2JiB1xqeQRVKRcr20TyiwtVmJB20bDNu8OvhjUO+9KEomQ0RJGJZhlXLZwQiA7pw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796246491;
	bh=sglbh3f8dtE8Vn+EMaIeyES8REphxMbRpVybxRVdaqU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=moOP5ZrC8cIFjRi3CeTyv4jjBO1aKdjB+rL6yHikQ5zeoZaGd1lalnp81QsnkEz46
	 EJMB3hr1JTPknddmN6TKHMkrcAIcMSNBiTCjXCEKZ32X7Epj3tzIyYQtE9b5VAIFWw
	 JT9rZZ0JsgO/nGqPIxFjYQnxQuhMk6hGcRhSqXcKD28Kp+MwZg/NMQtyY/TWGcjEhQ
	 LIOTSbM3BcardC4bKhKoK66PqNP0BDDlGawePlB++zVHANqJdJIvITayjubz+j9roa
	 h4putNAAcUdVCbkQRy0kzsQThyz16a7VRY4biTDpZXm0lWzl9qtj5ej2Y4/wy1bqt9
	 S1V+c7BdwDHiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3C45C86E57;
	Wed,  2 Dec 2026 21:21:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 64BC139B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 21:21:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4A8AD6F972
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 21:21:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id izfKfoCql5xv for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 21:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 21EAF6F970
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=j6ujoOW/
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 21EAF6F970
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 21:21:27 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-6b1afdf5196so5449844eaf.2
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 13:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796246486; x=1796851286;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sglbh3f8dtE8Vn+EMaIeyES8REphxMbRpVybxRVdaqU=;
 b=j6ujoOW/x4qgE3/wWDmj6N/AZCvlzcGMOsx8mosicDxLiDZuo+IYECQBRoPNiU8dyg
 Na9V5fZuaAvfiU/8a3/XDexRryuhzHmtdV5M2n5U8St8UJsk0azrbdF7MZt39HFu2a0Q
 L2ZeI7FtKqbbzF1eKKYaarWeBl/hP8kblZAjw5+7ARr8QlnoE59LxYl8ErwIaoP1JgvL
 eIv+Sn+tpNDsbjExYpRlcmYN22SmUoT7cg7XiH2gr6zNj8H8DugFXqq4JTzul9iaIf+8
 O2mUUAZpsMAfBZAaoFWQJs7Sv+uprGXfMrVigT1YYyUXPHX1957TMCmul3M3BXfAmr/5
 TjrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796246486; x=1796851286;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sglbh3f8dtE8Vn+EMaIeyES8REphxMbRpVybxRVdaqU=;
 b=Ockz71LGs8mAW50R5Vn++9Of9jIXDAGRi0Xdon3H26zf4AO4aFqqRCeR/JVqztwTMB
 vhwT4WS10w4pUeNNj4DyHgbq7AUb25PMRyT8KkZwrYpUyg58EzUJU0TvGOmRowpfd4Kk
 375KuqSNftdlP1ZkKZCxOe79LyjnREWw74UWpmY50OiLpI9Wchc3vOjuNW354G0zaGIx
 OPoQrCV8sl+xmeTdkGLZ7WBBYKPqVt3iUSiXgGos/60vkfNk197tooswU+lfzrB7ZVFe
 Tn/DsUh7yMIzHJahjO9SZpfM+fRhJzns1Xfkm2kt2Vm/SyuhyLYUlszO6vedWy4H8XvY
 EX5w==
X-Gm-Message-State: APuU4Z/rAeD2leUKh96HZe/mtdvC+aQdfB88UIIvn6i+UAczMjg+uUAG
 iPG5U8MiZPCKLzvSiEez/m06m+8be5kXEqZyXBhcZuC3B/M0vGU2y0ESCa7FyzGCPXjKe3qY1iY
 k4qe4
X-Gm-Gg: AZFdTZdTgEyYw7YwgYhFxWwZhv6p2sGlg2zChfgkV027PEckcGjBMxxI1o1XQdIeIfl
 ZBsGW/1D/GFaK2o5mrDyQVnluTccsBQdBVm8Eh8rqKK20gFJaGR8CmuaE7wAafkI8U58M/M4ma6
 Ss2mwCcx6eV6L13tfHtCe/RhL02nXE4304z0QxwfAZu2LpDNW5aCgj/7WkIIF6vm/DjU6Wg2IPc
 7zOVBxYA7c3fAOIRpyeaJepWn2aEs1tNCuBcZwCSbA37sSH89DBLrl2KcuuTslEm+1NIbEeWhKW
 n/40XAQGOmb33sdUWsb54kfF6gWcSZMGle1+wi2xJ0LMuaVXEEf+p9t2qvtPvo1+3eXu2YaSAvN
 YuqMZN2XJBxKvf1mCKEeA+b3yEHylZZND/JhagJhut01qxZEOEJ15IA1yOdgQxAhZry12/OsL4F
 X8sBZyglCcCZ66zjdEZcGocLfJZiAi3ockVKt5Nep9yVd9pqSfGZL1opL2/5Tx5zSSEHydvhH6w
 RV1MexkuZ4mkti+v+Ph8YhBZYgxEQcqBqVRLoRH+JEpnO19LQvltSJLCGwhdLtANCMpNM4wCwLv
 sVHLcHyBTEyFuFMcXhyG5+Zvs04ndTZYWw==
X-Received: by 2002:a05:6820:614:b0:71b:7e03:9d38 with SMTP id
 006d021491bc7-71b7e03a10bmr23511969eaf.7.1796246486515; 
 Wed, 02 Dec 2026 13:21:26 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b6b680b66sm22446776eaf.9.2026.12.02.13.21.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:21:25 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: u-boot@lists.u-boot-project.org, Mikhail Zhilkin <csharper2005@gmail.com>
Cc: jerome.forissier@arm.com, ryder.lee@mediatek.com, 
 weijie.gao@mediatek.com, chunfeng.yun@mediatek.com, 
 igor.belwon@mentallysanemainliners.org, jstephan@baylibre.com, 
 GSS_MTK_Uboot_upstream@mediatek.com, trini@konsulko.com
In-Reply-To: <20261114091049.2418574-1-csharper2005@gmail.com>
References: <20261114091049.2418574-1-csharper2005@gmail.com>
Subject: Re: [PATCH v2 0/3] net: mtk_eth: an8855: fix packet loss and sync
 with Linux
Message-Id: <179624647203.3586051.8531745890343020094.b4-ty@b4>
Date: Wed, 02 Dec 2026 15:21:12 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=903; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=6ZDNy6M25WRxHOQI75HWls8WTwJBSOVF7UNIrws09qQ=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEIvMxw/dNY3NkU/FpsJswrxWasXdVK6PIimhM
 01VVgtIUd+JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxCLzBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A158IAIFK9gC1aIzB/KR1Hdqg9amTsTbigTrfuIEjmTo
 aFO881MfO/7A0OcW1bUl4YFN0tRNtrNb109KqEX2uRIRpszPutyscU4hF432Ze9UGAK4yMqLgiQ
 Zb3F6t4kc83DwXonsdL99faClEUlKMsweXvi6nogtEldluTjQmf+cDyE9BLtE8KXHJceU1GiwWI
 URuaya2eGkrAJI5MU2hnTkYuaxauG18CJKJh8Oy2775C186yRQ4leTQtyjMyA1XTuzfMOkVT3iN
 VG8X5fx9APehkMAUnFW9ixW6HejWFb/WpOYpbS+mzFHzfoloOcv7oEDWANYkxCZ/idWTzSIyjLA
 HRbY=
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 14 Nov 2026 12:10:46 +0300, Mikhail Zhilkin wrote:
> net: mtk_eth: an8855: fix packet loss and sync with Linux
> 
> his patch series aligns the U-Boot Airoha AN8855 switch initialization
> code with the proposed Linux DSA driver [1], fixing several register
> configuration bugs and improving overall signal integrity.
> 
> [1] https://lore.kernel.org/all/20261009161102.38961-11-ansuelsmth@gmail.com/
> 
> [...]

Applied to mediatek-for-next, thanks!

[1/3] net: mtk_eth: an8855: fix bit collision in RX_CTRL_8 register
      commit: 188f29080b3d6500a1c79f88312ad95908f051aa
[2/3] net: mtk_eth: an8855: sync link error recovery config with Linux
      commit: bb6b32ddc344ce02b233175296d20f950c949fc3
[3/3] net: mtk_eth: an8855: sync SerDes tuning with Linux
      commit: 2fe2fa3bcb0ab7b62c5ef58fdfa176348cd5280c

Best regards,
-- 
David Lechner <dlechner@baylibre.com>

