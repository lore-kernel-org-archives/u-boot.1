Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7F7606A339
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0D/74nzb;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=SDg/KHJ5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD7D981F9B;
	Thu, 10 Dec 2026 14:00:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id izuP1yW9r7hV; Thu, 10 Dec 2026 14:00:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 05C8581F96
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911250;
	b=TM/N4uxOZBcIGwyXDaW1DAOwt+c53KcuuQlk+CWG4860+OWUYZ/Q1og+WAeqGBZioxVW
	 cXTjXubdOXdgcupMh6CC1j5iu1oGgsWHnzA9S7GbNCno0R8kAF5Y1MJlOAajDoNcZcFkg
	 g8eAJGKUMhkJLmGfkbBZjXRmC0u9h09KcxcAJ7PBCMaAhUB+qGVO04MZI1G0Dy/co8gV0
	 XWaTtk/EhzeWIRZ9KwsQMvjsC4QhbW7r5ORwtFN+gGeaHvZZoU/dHTZbjwk5ZgnAdMSDH
	 h84rweH5yaeOrqOHJdmi5vikbdC7KI4X/2kd60LwnG0DpxhEqwHp4jRtJ01eMqmFR5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911250;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Infomaniak-Routing:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5cx5qJnuCIY+XUXybg5+aeTY2xwOb45EDCqwB6RpYJA=;
	b=QgPmRY09VpYSsTtaNOFsSsxc202ol7aDqHZX+oKtdpRJi7e4ETs4YzHS6eAJhmM42Jz9
	 OrruWFkmTU7/q7RgmZGabKnDQuDpCLiwVZnkDCgT6FxLrbYWt/0Pmrfj3Y9oGe1BPEcbU
	 PB/Ovgp+NNhhDvQd418fGiN/o2yXIHQdNjlwu8VLGjHDLLyJIRHsG4ABaZJvGlmo8hjKp
	 ww9qJxNcx7z+mgtzwckKuN4he+yRRYOt0XXaMA0SgRYGXmSOJrMVSG6ITyTe5AjxcfoPl
	 Ytr1m/ywWT1Pz2yjekvwPz5JK6K1zrJaReNsNQ+wcVkn9BmL0KyDkSTaMSl8P7hvRhg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796911250;
	bh=5cx5qJnuCIY+XUXybg5+aeTY2xwOb45EDCqwB6RpYJA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0D/74nzbVXl9iehGfVdO4MtjW4Ake3LlTmSsegjPN4gxvi+KeUbGFhvvv8f8am0eN
	 xF6eJYwo1ThZ2S2Z/QHv5UlhdbwpzdryLIH6D/SDXCEHzQg5g/t8daNj8ffm69utFv
	 sf7JQhuoXFyQHChoIMUG7yKs4mZJKzTc2Ii6f5xddg8ctxEwyvv6/3bcu7rfewicsl
	 Pj+7fLe3e0mp/oVBrWs1FsefP0ictvT82dnIhvJh/dhNWr5TeunQ5I0WEY3CL1X7wU
	 ULwySVj4vA/IKroI/1vMAlQfypAkbf/0peEjhd0vv5kVEHcK51gHpTl3KFmtQocB1i
	 fr4tj783+FOmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05C8581F96;
	Thu, 10 Dec 2026 14:00:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1627B2FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:00:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8E50940B6E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:00:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YvmmMN518ONN for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:00:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DC230406B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.125.25.10
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.10;
 helo=smtp-190a.mail.infomaniak.ch; envelope-from=u-boot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=SDg/KHJ5
Received: from smtp-190a.mail.infomaniak.ch (smtp-190a.mail.infomaniak.ch
 [185.125.25.10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DC230406B2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:00:22 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:4:17::246c])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlZ903dCtz17G4;
 Thu, 10 Dec 2026 15:00:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796911220;
 bh=5cx5qJnuCIY+XUXybg5+aeTY2xwOb45EDCqwB6RpYJA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=SDg/KHJ5/CxmhctBdVnV9O41OCLanc85+aYJatx1AcLjcXk82CoWUYtR6RsJ08cyr
 bzerj15M0hJYGFQiF6o53FRYEdWm0P9AL4F0cqfW7h1ZLAEMWShjKbVDh+2jQlF4jB
 pzisTlSgZKupQ1oNugbZFl3onm4HnE2ZcvUwWus3D7vFdRjLRYKaGWDzMjzwTfaQxM
 W+t9Ammm3Xr3vvvp7AtEtak2PUcXr4dp/8/Bjo0P3g0KnDnzaVGDWHGS/np0wvPKK+
 Il0xWzaeftchu7iDVYRdKeMf94LE4M1VSJx32Vdozsay+LKQtUywnbx6ZYjBD7DSKu
 Q9ASPZwSLWnZg==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jlZ8x1ZZzz7RN; Thu, 10 Dec 2026 15:00:17 +0100 (CET)
Message-ID: <998f4441-0736-474e-9388-aa98c2b1729c@0leil.net>
Date: Thu, 10 Dec 2026 15:00:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v4 08/11] luckfox-pico: Add the initial support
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
 <b5dbdae4a9c13fc49def1e3a540a8f86b6a4187f.1796900951.git.angelo.compagnucci@gmail.com>
Content-Language: en-US
From: Quentin Schulz <u-boot@0leil.net>
In-Reply-To: <b5dbdae4a9c13fc49def1e3a540a8f86b6a4187f.1796900951.git.angelo.compagnucci@gmail.com>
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
> From: Simon Glass <sjg@chromium.org>
> 
> Add the initial support for the Luckfox Pico Mini B board, which uses
> the RV1103 with 64MB of in-package DDR2 and a 128MB Winbond SPI NAND.
> 
> The board boots from the SPI NAND, or over USB in maskrom mode using
> the u-boot-rockchip-usb471/usb472 images, in which case U-Boot runs
> entirely from RAM. The console is on UART2 at 115200 baud
> 
> Signed-off-by: Simon Glass <sjg@chromium.org>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> (no changes since v1)
> 
>   .../rv1103-luckfox-pico-mini-b-u-boot.dtsi    | 10 +++
>   arch/arm/dts/rv1103-luckfox-pico-mini-b.dts   | 85 +++++++++++++++++++

It's a requirement for Rockchip platforms in U-Boot to have upstream 
Device Trees, so the above is not allowed. Please work with upstream 
Linux for the Device Trees. OF_UPSTREAM not being set should be very 
strongly justified (we have a few boards that require this for variant 
detection in U-Boot).

Cheers,
Quentin
