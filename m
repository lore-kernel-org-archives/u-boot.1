Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703C6606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E1QBhZuP;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=Gy0I82dQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 49DCA6064C;
	Mon, 30 Nov 2026 07:00:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1fxiehd2f9zd; Mon, 30 Nov 2026 07:00:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A075460600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796022028;
	b=BQ6h4a6mIj4KOQpG243BWvPvLbjEPmo60DChmZir6sZqfAjshjkvmJ+FokEXv6zkMU2H
	 SszYTjW76uTg12nfqbdif8Xvbh1zW/qDaMOWCUz7ci2J0Dbo/ldnD08szVp7E4Lz0HznL
	 OfaO9tNlhLKlcEzpaltXRIOHb4zucvwZxG6ajqEqHcaw5PNTKBGvbjpPyD4BtO8u4dGRS
	 M7I7r/vL1EJdV1Ok9SvhgxOxH59/YUfyETRqNEVPvdFn94JF4HLhX1sq5kBYmr+RgwClU
	 PEFJfQwusvniJsbGwPMFc/N6juHa5VgxDKp/FWKsELTDtuo4ZTbotZVXRfDzWoEPotg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796022028;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OfA89B+IXeRziFKpWIhNLZTGb96yGzWmA7YroyR4K4Q=;
	b=OAo9mzodZU1i4fHEzNGUlETcB+BtYcxU7+Y2kMXm9Am0joX48Ja15J6cX4VgUQrmkxGz
	 fVvvhD1tllWXAzh7Agub0eLIxuDv6/g5ReiuWKNLYtDFaB4W34NjZg5S53t23JSIvUB0w
	 hQHlks1zjKFWjTB31wQpnm9X3uhInwKJQPH6mDksZEIjLqTMRUVQ3qh9QrVHKuzGwM/96
	 8KdsroNrHDAdKE8WoipHMsLL64asojhOd5xZu0Ck3SFJ4NyCnfSw26OalQCDlthdpqMjf
	 Zivm537/NlyVKOckwsePkknatPe8fxPVZ7nYQiJKT1GPrscu4gem0neXpCXnyu2jeng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796022028;
	bh=OfA89B+IXeRziFKpWIhNLZTGb96yGzWmA7YroyR4K4Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E1QBhZuPzfSZZw0kReZvyqi/PQSQKxI+Fn69NcJB5Pfqc73WYgKtv/zFVtQVQKpiJ
	 +oAd5FXlc4fxS4O1aaPt6JgKQL3/dXv8VhjEBG9xbdajhhEMXYCRsNol8I1bSXAZcw
	 01NAifRo0anPKg92j9MnlEr6P9bAFrEhZYavJp82q2jxYyaq2Uk3MIkqcwUquAtruu
	 lDhv34lUc1lKxhH3gE6V54kO72/nwBJWovZRCltIKQA1AxjO1NiKRRNTGhLwhdBjLQ
	 ZLkZKiPyduWQ/daySUXHhgqc+MiJHnT0SqY7bLY1+HItpo8P7uzCN16OlqwKdcdBU3
	 NIYcuQwMtvx8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A075460600;
	Mon, 30 Nov 2026 07:00:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A8B8D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:00:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3C99240582
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:00:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MVJkqa3i8eyM for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 07:00:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 481B24057E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=Gy0I82dQ
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 481B24057E
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:00:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 65CB010CF42; Mon, 30 Nov 2026 08:00:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796022020;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=OfA89B+IXeRziFKpWIhNLZTGb96yGzWmA7YroyR4K4Q=;
 b=Gy0I82dQnCjlEonfGluN4haB/S1P92YVZ74LyWsQUxZUzEH61YCuXLgr28F8vPWXrUWnzf
 JMP+KCvtB8nZzybXIwtpW45M4WInzguBCSx1JgF4H28TweiQY74EiOqRQI+FHJQFcNeHmd
 tlWsCfO+xHDK66n7YhcOHdEv6KIIsdGan+XFlGtpgLvOJCzfm37Kz/6HuAojH5r4DvdQAv
 d3GWZ7yb7aBtEtakV6DXk+nOCqlAlt6l5fc4reFL4c3GzVUkMsWwdBpnaxxj6WqVEq+qFe
 bdcIr8jco61hLZekg1hWRRWsJgFhVlfbcywZssoWi2dkRASxyhaXRg2X8j9HyQ==
Message-ID: <f291e281-5d32-fb9c-375f-dd37b548f58d@nabladev.com>
Date: Mon, 30 Nov 2026 08:00:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v2 3/8] i2c: mediatek: support 36-bit DMA addresses
Content-Language: en-US
To: Carlo Caione <ccaione@baylibre.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org, Chris Chen <chris-qj.chen@mediatek.com>,
 Simon Glass <sjg@chromium.org>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 David Lechner <dlechner@baylibre.com>, Julien Stephan
 <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>,
 Lukasz Majewski <lukma@nabladev.com>, Macpaul Lin
 <macpaul.lin@mediatek.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261123-ccaione-upstream-mtk-g720-i2c-v2-0-7d3f843db7ef@baylibre.com>
 <20261123-ccaione-upstream-mtk-g720-i2c-v2-3-7d3f843db7ef@baylibre.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261123-ccaione-upstream-mtk-g720-i2c-v2-3-7d3f843db7ef@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Carlo,

On 23.11.26 11:22, Carlo Caione wrote:
> Program the upper address registers on controllers with 36-bit DMA.
> Reject buffers outside the controller's address range rather than
> silently truncating the address.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>   drivers/i2c/mtk_i2c.c | 15 +++++++++++++++
>   1 file changed, 15 insertions(+)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
