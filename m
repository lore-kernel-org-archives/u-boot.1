Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E51606A33C
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zPvq4NPW;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=iZHncglX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 70DC0812DC;
	Thu, 10 Dec 2026 14:03:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4PQwNbokzrqy; Thu, 10 Dec 2026 14:03:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D5A0C81283
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911380;
	b=Pmvzh12IyukoMrSDYFGHwO7HpyOBpMyOWdggOJRGkUycX/D/iZw9MgBZnt/wc7qmgiCJ
	 7HDEYiZMnpc1YoSSLTZ2mrg9gkLHWZGkKLJMT5y/aBnJXTFzP/SvpyvL8t3yuRUGBbGRB
	 REXZEt8KxySvilIOqEFRyGtgV+5bBy0rtWR7tzvY3ocoKPt43ZSOtNbC6id8moEztCDo0
	 ghF9SEf1tuduhTDNweRiiNHnKnFtGL78Gu45qHeCp6EptLrmOO+nZILA2Y1IDLu1AbIGg
	 JFchlgT98hHz+BjjWfoJt0cD+uwkF2JhNJExgN3kP+7nsjt/fu9yki4N4aqK/q8XEuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911380;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Infomaniak-Routing:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=14BUe5/6bwDRL+KA99ANW4aR1od4gQsaf9aZuwSkMFE=;
	b=S/97sZrtwnPofnbD4nwjGzwDWFdnSYfMcI2fCSA6LkiSGakdCe/VettbwcU7erTm0lFn
	 tL10Orkl4r17N6Ef48S3OPXkI1TdcF+cvG+AhNAyXnBFt61rQODisvzbW1ghfpYAwO8lV
	 UtQcWXFZhFL3TkQ6bZKakQ7EzDx8cOaqsscDe+KA6RqFepAtUHzf6BV0fsJDBil5UdBag
	 d+ZnEjIfadxlyyKqfTAlKngdjlnVHORI9Rfbu4oSV7y0udkorAxpUmTrPmY/9HpI+/UPJ
	 LXpgvLRlua2Nsrs1FWachZOvH/bq+v/7FaC+2Mdg99RMXzSb1cqfSyyo00SNJGF251w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796911380;
	bh=14BUe5/6bwDRL+KA99ANW4aR1od4gQsaf9aZuwSkMFE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zPvq4NPWVEvwsX9u+pVx93fGVXv6eOpC+0GSkmE7WHp+LXalEZIUEu77IeUoaRR2R
	 eaC0358GrxlXdtveNRfcNS8kTTxIWfeS0PgfE5/b/OvuGKFWamEta+Ox4Zni45Ffce
	 +ZqqcmjSum5QpbbkLYmCrFnSHIa2Xd6hA9h2HFitY8W4fjmsys2wuqYudTTTo+ahMC
	 MhdsUrXNSdGEDazx+VShM1B9sqwNW02r6f1ae20tqb1DDdaT5ftDJKOQVu2HIZ5fPj
	 WNMHCudF/eMkb+aOsn1vVEIIz9lFYlrR3QinoIt//WUBfiFN7BLuj9WJ7PBZzVa9dP
	 LiSd5XBQDGQuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5A0C81283;
	Thu, 10 Dec 2026 14:02:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 641B2478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:02:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 49C2040BF1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:02:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IR-3Ev2CIPFr for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:02:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5442040BE3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=45.157.188.8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=45.157.188.8;
 helo=smtp-bc08.mail.infomaniak.ch; envelope-from=u-boot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=iZHncglX
Received: from smtp-bc08.mail.infomaniak.ch (smtp-bc08.mail.infomaniak.ch
 [45.157.188.8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5442040BE3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:02:56 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:7:10::a6c])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlZCy4YdTz19PK;
 Thu, 10 Dec 2026 15:02:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796911374;
 bh=14BUe5/6bwDRL+KA99ANW4aR1od4gQsaf9aZuwSkMFE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=iZHncglXIGGD6gZtwScSZJIwi8Ttu2bnIZFUEEcFWA39Pt0FiILvw2MR7O7lJVZXU
 tJX7Lcff2BzEtdR6PNXhFKRBjzuqJxz7DfSadPY7pJ8vaG3ocrlnLuqodXHfE0OHh+
 w5GZZ/V1VLvbOWwYekHUp2ms8dwVisPmlGFSgyNSh1bbZLrfPSqlc+1baYp/HQBs8y
 QNl4bEPrThgV+tNRuhYSGqsgBgXB5nx47jLWs792hjvtlsfRALpckpuV2x3yHAwf1Q
 TYFYa/lKUjJDMsz25LSjQfAeiKD8NZ5EGthSzOoNkBM45gpPt0I3bvEA6DX74Yox4D
 ci3DDG6sGgZ9A==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jlZCw3kXkzmWl; Thu, 10 Dec 2026 15:02:52 +0100 (CET)
Message-ID: <c97285a5-014a-470e-a14b-4bbc22b5a722@0leil.net>
Date: Thu, 10 Dec 2026 15:02:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v4 11/11] luckfox-pico: Add the Pico Mini A
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Simon Glass <sjg@chromium.org>,
 Fabio Estevam <festevam@gmail.com>, Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>, Ye Zhang <ye.zhang@rock-chips.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
 <12152e46889a028e65a0a8315ca50b110592fab3.1796900951.git.angelo.compagnucci@gmail.com>
Content-Language: en-US
From: Quentin Schulz <u-boot@0leil.net>
In-Reply-To: <12152e46889a028e65a0a8315ca50b110592fab3.1796900951.git.angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Infomaniak-Routing: alpha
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On 12/10/26 12:13 PM, Angelo Compagnucci wrote:
> The Luckfox Pico Mini A is the Pico Mini B without the SPI NAND: the
> BootROM loads the idbloader from the microSD card, and the SPL has to
> load U-Boot from there too.
> 
> Add its devicetree, without the SPI flash controller, and defconfig,
> loading U-Boot from the microSD card.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes in v4:
> - New patch
> 
>   .../rv1103-luckfox-pico-mini-a-u-boot.dtsi    | 79 +++++++++++++++++++
>   arch/arm/dts/rv1103-luckfox-pico-mini-a.dts   | 37 +++++++++

It's a requirement for Rockchip platforms in U-Boot to use upstream 
Device Trees, so the above is not allowed. Please work with upstream 
Linux for the Device Trees. OF_UPSTREAM not being set should be very 
strongly justified (we have a few boards that require this for variant 
detection in U-Boot).

Cheers,
Quentin
