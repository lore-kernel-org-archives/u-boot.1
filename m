Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C6C606A33B
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CghJwcii;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=EGTT/lYk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B207060658;
	Mon, 30 Nov 2026 07:12:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zv8S-7b8wvzu; Mon, 30 Nov 2026 07:12:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E424560600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796022767;
	b=K4lQEAOwGamQ6+C+qqeLhUUH7oLYUCSDxJ0xKN2yLGffOKIpbrKi9P0plgzY2pCcsmkx
	 T/rf9CqDG8Z5iBg3DsTCP0w70MfIt94uXHobT3wpdE78XYdVW1nhu2YkCXIZQjaEbn4jL
	 FkpJFyUYRiRnT6+Gkhkus2fuuvygFbZTUSkvYeS5owZTshsEfQkH7wIPlzHByHFTKECDj
	 2xg7cZ+kbKM+Ms4BBMHxV+d47M6ERf2GMRkJIUNnJavFvmNTIDes9yhvs4L3e4QzWNzo0
	 Qp8lBuTePzISBtXZXd9ZTKOvUOQundydvJHOR4bWYqrEaiddyEYQdrlx4y4+RkiA8nQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796022767;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:References:From:Subject:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RsfEidA5N16/Sklk6pz5fgt77tn8xUo4JB0hprakUv8=;
	b=LzXl+iD5NfIh0gPrkNeIFrq87Ni+JZlb13+jY9xpy1e/24GXgdJiKshW2H46SLGr6xaW
	 fjZJ6+xDsVjWqmJukxKccXp2/hwevrkY11B9vgU9hslVwZPMYjJIiFlNFEm+NYfbudpKp
	 goA68K+Fd0tPKuqaV7ejXm0ijaQWPN9ckaeQW159cm3Hb6GpbsvWpHbTucZhBV6h1OOj2
	 ByvkVfU5M0ZBQ5dyvmiINoanKuPnr3Q3xJa8Qnk+7bGZllAN32MsFvUetVomCJTZ2mWs6
	 mk2VykVT6Baba5GXLblemGps/evn9f6X3GuOq7i85cpazERboDNMpPgoEo9aaKAcCQw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796022767;
	bh=RsfEidA5N16/Sklk6pz5fgt77tn8xUo4JB0hprakUv8=;
	h=Date:To:Cc:References:From:Subject:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CghJwciivBTTKF2+dceDiuWv1/Kf2K9rj/tz1lszaji00fcXw3WPHdt5Ag8vZbcXM
	 CPMN0pg/rqHgjxzxdphheYbJ76s6Rdpjf8FntHKanqSWMytE1eZs3HtaZOQr0poRdg
	 UJEOCpixxclYQimLWxjZIb4emrm9srYzOjUbpgQt57AgC39rMTJzEb3CXhRHuwO121
	 cWOhXpPbb4AkbiR0++aEHl50qZugec05WL97XKV9j0DZTB7jGMZ0BivE7/U98Cl84j
	 WGQrWK9knsas1kyETjFZYGlMjw49ucrKQqsNLwuS0UyHclDyTTJi0gMy2WqyaoP5nj
	 ++DGPsuM20r/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E424560600;
	Mon, 30 Nov 2026 07:12:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 56E7749D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:12:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 42E3C40526
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:12:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2rKmkHXm9xcR for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 07:12:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7278640522
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=EGTT/lYk
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7278640522
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:12:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6CB3510CE33; Mon, 30 Nov 2026 08:12:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796022759;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=RsfEidA5N16/Sklk6pz5fgt77tn8xUo4JB0hprakUv8=;
 b=EGTT/lYk6qK2vziMJszT5DGivMDqD1EbZxuNTzkSatUg9iZLSFH7qKuTUWFMLSorMHi2xq
 ypMSOf/SUBZFyP9SPQeRdht80ko+KHpr53Gj+AWT5xopg81DOEpMdybSL2S3sTtCJ07TXs
 pLxodisYGbVG/p2z149x58ot71+48lpTK/h4/67yzNgPySq2Hn6GmcCst8lv9MRFTktKDW
 dWYWKZpa/mxUooe0QIVzRPufQjNGC3ORodkAaIsgQ2QjX0UJurJxj/ZXLya6azXhmujrqu
 uojkFjb6H68iUB4SRS00sowmnazTA+yzLM/1WasnGNM566mVyUrPusb9KPvdSw==
Message-ID: <323c6d4a-3c29-071d-0cec-23c288907d33@nabladev.com>
Date: Mon, 30 Nov 2026 08:12:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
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
 <20261123-ccaione-upstream-mtk-g720-i2c-v2-4-7d3f843db7ef@baylibre.com>
From: Heiko Schocher <hs@nabladev.com>
Subject: Re: [PATCH v2 4/8] i2c: mediatek: support the MT8188 controller
In-Reply-To: <20261123-ccaione-upstream-mtk-g720-i2c-v2-4-7d3f843db7ef@baylibre.com>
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
> The Genio 720 uses the MT8188 I2C controller. Add support for its
> register layout, bus timing and DMA handshake. Restore the bus timing
> registers after a controller reset.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>   drivers/i2c/mtk_i2c.c | 324 ++++++++++++++++++++++++++++++++++++++++++++++++--
>   1 file changed, 316 insertions(+), 8 deletions(-)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
