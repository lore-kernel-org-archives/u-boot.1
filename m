Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0214C606A330
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 15:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lyjcyAZK;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SsoVphvr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB0E04057A;
	Wed,  9 Dec 2026 15:57:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sdiVw5x7Z_fN; Wed,  9 Dec 2026 15:57:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F139340564
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796831879;
	b=I5fIZaASeSzxhx75x2vQQu9GWqO4IBogiAzppPycNuEO715IpI8XNR6LROy88ClsBeBn
	 h9wmVkFTM1U0c8dGB6SA0zgUGeraPaKN+ahJLwtvw4ZFRgBlhyYAaHUrmmIOUQsxlLyRq
	 6maXGyRnd1mxrSTy7hO5Uoj57vNdRjcfKhlpsYvbguzQcYG0kIZo0HM7mnvG+8UNsEWA7
	 v217Ums7vMLz7d86tromsn0lvbX0iWCpKpA6fKdBmQ1ncwW32V9ACRP8PGq3nAj0VshQi
	 mIni5NAJzmu4a/isKiU7bMCu01vWLCOs9JUl5Z6wvG+J3MB6rFctqjOnwZYfV66RJrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796831879;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J8PjhRa+LHeQ0qc4wnvjKwhq6lFImp6DnHlpHSBOIBE=;
	b=p1P9FcSwrTQRyP71gOdUmYFPH94u0za7iiYQKkEgxtU22T5LHMDYOr+wKYgcoM0wFgLJ
	 IjB6ggdD0jZ4r3uLGQJFYnRc1vhKVgwxzn5zje26V/MqodfRBpSWijsJqDZaMybL0hUEE
	 PbgyuowO+GP2nLWUO0152k0F1293hCYaWmYx1o65VaoSgiH/KeoX6FkWoEhbADmSo2EZs
	 EzSBJbMbFLsd2KML8mbjS9ZqknW/5tLFeOVwGa2RE+LIkQUO+9NzTXuFTIskzHlomePwg
	 7GmMMbi7iU+K5250SRLEyUi5TDZkURmxWv+d7przIe1Looi4kKTywolz5WqfTsBFWrg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SsoVphvr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796831879;
	bh=J8PjhRa+LHeQ0qc4wnvjKwhq6lFImp6DnHlpHSBOIBE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lyjcyAZKPJtW/0Nkyc5ohjBO0qF36POSwRnY1ZMC7Iz0bS/W1GVwXU/bg7HXIKkGg
	 Tbr7+M+GUnsuLqwAp5GbOqof13BJ6aNy7Uuiemcfr/fRBkDAxOrKOmjgsBOVYHNi4m
	 be/r5r8dlwZypJ98/xJUdTLeL5cjdUMr2WeDpgCrVhT4Otrz3tA1qor9ZfVeG7T/pW
	 nEFpEXEm3ZvLg9cRfUYXpqMyBzbBcip/dTiJlFBK5KvufQvQJazGRnywzNvM4EbRHl
	 LyrAIj39+MlkDjtHV80+pgSTJdrJsBFQaEVDHTHqRiPTPgNymkHYhlErWRPg5WxdSU
	 ls1329E6T+Okg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F139340564;
	Wed,  9 Dec 2026 15:57:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 30CA51C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:57:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2293E40564
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:57:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E0BliotVMajO for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 15:57:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0175F404A2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=SsoVphvr
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0175F404A2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:57:55 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-6ddef424972so910361eaf.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 07:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796831875; x=1797436675;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=J8PjhRa+LHeQ0qc4wnvjKwhq6lFImp6DnHlpHSBOIBE=;
 b=SsoVphvry96yReMFjYovvhQekyB/4x1xT95z3Wsh36sGgyHqzmogvTOQbNCM5v+CSV
 J2m6IK051zpvv8Feqqw+TDlHnYJXOldbqx/HzFZO2XguV4bb8j3aj/Xic8S6Xzu3PX3d
 a7wbpTb1s1OSpqBuO0/+3ZFNWKFyukc6NzF4a94IyqCC8lz42o3uFHfsTcJrxCCwxQ3E
 Rj2brIkUNLfQG3IowxZqCE86LxesYL+ErDzFtTK6Xtol/I4FRg/b//bd/3gLQhgpnLif
 NGkAyqrzlBOoXaABLDXj1RLQgEfcF2+zvnoQeQSNpBSHWhtEhgmrJoCGA621DR4LUhUH
 pHWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796831875; x=1797436675;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J8PjhRa+LHeQ0qc4wnvjKwhq6lFImp6DnHlpHSBOIBE=;
 b=JgYwZrZOQWA2SWxKtlC7SUG9rfPpBjP08lUPiFK06AeDxqfQzggDpxSyaNDzBxJEqy
 0fWAoFiIDz89VPQvSMzCwKgtfqmsWjos5M2zfDo3icSZm6B7m57J2NlbUj4VayklXPG6
 PRW7S3p7IWTZvfv9znm+b1GUDVY0PHn+D0BZHr6PRR2/W13L9zjYIfXjnVDJtb8g6wzL
 X4uMN4GuBkF9kMLS66Tf8MTWV1I5/AHYHdUXr84rpcUma93HaWLkyXg8Lc0nhCQ87ppl
 EnPlx0grwm+BzGkwKH/Jy771xURC6oJKqvVGJtXyhtr2UfPjcQ4uCLh90Reorx+dy/uo
 SRfg==
X-Forwarded-Encrypted: i=1;
 AL+hErFU2SF2cFu6dWd9pS+TqiVby9fItYMc5Nf47dcT9S6naRkQWRUR8D4Ubv9J7QxmiafzSJ1SYhk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9srOV79vnShYBxIrxNMibeed6GroBRXJbWWeUeZAI7R+O8vHpw
 fhvlYlLQ9iAj/K5gxKUpxPA38JKMdPAMxYtp173quMJNKTH2u0J1h1R9ZkEMARbRaWs=
X-Gm-Gg: AZFdTZddmvZGFBfVbD3p8CMIPSTbW8TE+zwI8bbZ9LTzRlfdWVlC7sdiB6NWvka0bSA
 w9ogAFvEFbNK04p09t1Bu9qCu2DNIddFUkbDqL+D/mZr2sJYMOKQpWdto0mjTRbtEvspzqZ6FoG
 7TKsadLY2GIhPArt5iiUu1A5Jo0r2+lmUAzPWTcvLRtgyaCEAer7ZkyuxSS/ZJr2h37kGGUINWD
 UgtaHQ/A0GAxuC7kpbS1kOQev6OPiZyTYBmozhV1R7FTJsFe9eXrKbTOxIGX1T7Nzq0KS8OTofV
 COLDsBYjCC/LLD7gGYMkHiyEAKMTavdIihgR6WhWecP/zdhOvO8d6is9WCgM8HanWigpekDc2gt
 FfNs1IhME5y1hPVxwSEwBrhoEexSn1hcQD9fCvE4VIiTzThBdtFunsI/lLndQ9l3J18fwFPxL4V
 zBAjbiFeu0r6LHFPXIxX7Jjsx9JQ19r8ZY2ofwrLU79L5TWN2A3W8t9FqaXj+oIQ9fdjioSAXC2
 V9LduqjcbpTt9nsCjmROzVLbQO5xH1fZPepyyvoRsFmpmcHFNfJoJIM0sfcpjn2xTyXPlYmMSD1
 u4YfG2RP0pwEDfDzTZLyFq6X/7YpNHzs5/oOcv6s3yjdnV1yUy1XylfPXYaBW7sBpgJnzgBb7g=
 =
X-Received: by 2002:a05:6820:a758:20b0:6f7:c0ec:1a66 with SMTP id
 006d021491bc7-71c299a2bd7mr1467683eaf.29.1796831874970; 
 Wed, 09 Dec 2026 07:57:54 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:da8:53d:8309:1726?
 ([2600:8803:e7e4:500:da8:53d:8309:1726])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d997c2dsm2409447a34.24.2026.12.09.07.57.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 07:57:54 -0800 (PST)
Message-ID: <175d490b-ce6e-4d03-a501-1fbab6d07d63@baylibre.com>
Date: Wed, 9 Dec 2026 09:57:53 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm: dts: mediatek: limit BPI-R3 eMMC to 26 MHz on a
 4-bit bus
To: Pete Dietl <petedietl@gmail.com>, u-boot@lists.u-boot-project.org
Cc: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Julien Stephan <jstephan@baylibre.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Frank Wunderlich <frank-w@public-files.de>
References: <20261208190243.1025162-1-petedietl@gmail.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261208190243.1025162-1-petedietl@gmail.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 1:02 PM, Pete Dietl wrote:
> On the BananaPi BPI-R3, mmc0 declares cap-mmc-highspeed and a 200 MHz
> max-frequency, so U-Boot runs the eMMC in High Speed mode at 52 MHz.
> mtk-sd applies no sample tuning below HS200, and on some boards reads at
> 52 MHz fail intermittently at every bus width ("mmc fail to send stop
> cmd", then environment and GPT read errors). Because
> mmc_select_mode_and_width() accepts a mode after a single EXT_CSD read,
> most boots settle on 52 MHz and then fail to read the environment and
> the kernel; boots whose check happens to fail fall back to 26 MHz and
> are reliable. The 8-bit bus also fails that check on affected boards,
> even at 26 MHz.
> 
> Cap mmc0 at 26 MHz on a 4-bit bus. On an affected board this took eMMC
> boots from failing about two times in three to 20 of 20 soft resets and
> 10 of 10 power cycles. U-Boot moves only the environment and the kernel
> image over the eMMC, so the slower bus costs well under a second per
> boot. Linux is unaffected: it uses its own device tree and runs the eMMC
> in HS200/HS400.
> 
> Signed-off-by: Pete Dietl <petedietl@gmail.com>
> ---
> I prepared this patch with an AI assistant (Claude) and reviewed it

We don't need to know this. You are responsible for the patch no matter what.

> myself. The boot results above are from the same two-line change on
> OpenWrt 24.10's U-Boot 2024.10 (an R3 with a Samsung 8GTF4R eMMC); the
> node is unchanged on main.
> 
> 🤖 Pete Dietl
> 
>  arch/arm/dts/mt7986a-bpi-r3-emmc.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm/dts/mt7986a-bpi-r3-emmc.dts b/arch/arm/dts/mt7986a-bpi-r3-emmc.dts
> index 4e2e5262f5..889b0ffb08 100644
> --- a/arch/arm/dts/mt7986a-bpi-r3-emmc.dts
> +++ b/arch/arm/dts/mt7986a-bpi-r3-emmc.dts
> @@ -21,8 +21,8 @@
>  &mmc0 {
>  	pinctrl-names = "default";
>  	pinctrl-0 = <&mmc0_pins_default>;
> -	bus-width = <8>;
> -	max-frequency = <200000000>;
> +	bus-width = <4>;
> +	max-frequency = <26000000>;
>  	cap-mmc-highspeed;
>  	cap-mmc-hw-reset;
>  	vmmc-supply = <&reg_3p3v>;

I don't think slowing things down for everyone is the right approach. It
looks like this is working at higher speed in Linux already, so should be
possible to make it work in U-Boot as well.

Stepping back a moment to look at the bigger picture, we have upstream dts
for this board, so we should set a goal to use it instead of this u-boot
only copy. We can do that one piece at a time by changing our u-boot dts
until it matches upstream and then switch to OF_UPSTREAM. This is a big task
so we won't let it block fixing this eMMC issue. Just mentioning in case
anyone is looking for a way to make useful contributions.

So for this particular issue, let's just copy the upstream eMMC node from
dts/upstream/src/arm64/mediatek/mt7986a-bananapi-bpi-r3-emmc.dtso.

In particular, it looks like the missing mmc-hs200-1_8v; could be in part
what is causing the problem. If there are still issues, compare the u-boot
driver to the linux driver to see if we missed something.



