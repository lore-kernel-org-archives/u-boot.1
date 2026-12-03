Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AA8606A32D
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 03:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yGm+A6bA;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=MyTzS0UH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74B1040ADF;
	Thu,  3 Dec 2026 03:52:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HJocFyD1BtDD; Thu,  3 Dec 2026 03:52:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B7E7440AA1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796269954;
	b=pFoG51mhSUlrj5Uefc1dCHXlcGXJIqQbTXaxjHsChO/ztyaTKZNpp5y1YPFnI4yNU/07
	 ih5jf/guRfoBamlpfFP0suOGRCTmoEYQ9ov0GjBwHkBmW13ovgFfWP51HTe3pnaRf0E/G
	 Rs52NZuci28fuMFRAQu/oRVoTlOX/5ynoy8mKgj3hTdu6pd1QP6PMs6DoWgASuHrqgzL2
	 7CmaWSTRlB+p8qBpaUTQGGqvZivrj73lOFD6d+O0ClZXTjs5YNjBO4Yb1Ww9giFqg5asb
	 5TJr0Q0J6sPmk5vEOPhEZ9aTn5SdUmchX06b09u1g/TAX6wtKBtTWm4sBTtnGNLrHwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796269954;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/LolIJelCUUfjPoeS7e/oMd5XR8i1KOIEkQ7GThJMp8=;
	b=ZnBsRQngKxvtf65JegnYkehEeK0TKPhDeUE/r0bZcNUw86PxF0U4ub1nMF6OcVs77BPU
	 tA/5orQDuG7o64DzsXOO62fLJ6GTM7L7m9wgAj/jhF/h3fqPtGc9/hY5zb1Q3XJ7FODIJ
	 XDC9ZBPawcLHPOwvKJdOMhUC6iw47hF3zWHvWfp2Ce1tmF5no5dYu6U8xGKmxhQRU0tze
	 dG5wXEL8mDRzjjTkHr06Wg75rWGEYKLHalt7mWWGutmV67CTjCloagZqxqJO8s0JlpvOp
	 GJfQJQvssdrIzQfAuXr1anPMxix8wpskGt3fQFeUNnZuxsbj7GfcWS/qbqjCDl0TJcQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=MyTzS0UH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796269954;
	bh=/LolIJelCUUfjPoeS7e/oMd5XR8i1KOIEkQ7GThJMp8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yGm+A6bA71lpF0Z9ydwT6gTIqIblD0gr5jmLloco4ieXgElozZNBgBzRMo/OhTndR
	 JMJfptzv0aoCOxwT27wRN5rDglnwBCXh9YFpy3lUSEs5JOQAOCq1QnlQm34H1isGo6
	 EBrW9XlAY997nMWn8yW2afLYq3lkcjhnVj/bkHaNsBm5R5Apxv640STmj2gRQyv711
	 n3r4tIMe00mu3Ugesh7CsT8xAleJIFpZrLkU68nW/ZV01DAf88AnWTho+7HXc3m/Ka
	 92L4r8k5f4gJZ11VGrsms6ivgJSVZl6roQctX2JidAH/eBrpjcyGNGn0mREcX6tvYz
	 dZJmyBT6YeflA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7E7440AA1;
	Thu,  3 Dec 2026 03:52:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7CB7C3DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 03:52:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 63B1840AA1
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 03:52:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sLNzXM2r0VEZ for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 03:52:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 574D540A4C
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=MyTzS0UH
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 574D540A4C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 03:52:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 74F3710FB2A; Thu, 03 Dec 2026 04:52:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796269945;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=/LolIJelCUUfjPoeS7e/oMd5XR8i1KOIEkQ7GThJMp8=;
 b=MyTzS0UHOlUkXlVQi0VK8hCexqZNYSw3ZRmJySwDJBbSY3McXwqjVzaLnHngNoLIpvlLlb
 BFAYei2d5uWNMobpT9l0eTerNYiXtMQWPf1FyuDTAK7wdt+22ts2wn52FuNDBSw1BZ0n1z
 qFbeO3Kcz7xlq3/LiRF6p+Y2cDT+Wrc3OTCYTqcfBZ5CkmlKiS0IvUXEy4SA6oEwfh4Gt8
 Rn8EEeJY6VlPm+8NU18RfxbpwE/vn4RAOzjB6J83l3T4C1oeCXujiAQ17ShZQvWThkDQWI
 mzPczJfbrBNry8YP/0QNwoz9V4uDpduuptZpsFIRQnnPZM6h6vRf4hF6mv3kQg==
Message-ID: <947cd394-241d-fb71-1ea8-c3d11d33a12b@nabladev.com>
Date: Thu, 3 Dec 2026 04:52:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v2 0/8] Enable I2C on the MediaTek Genio 520 and 720 EVKs
Content-Language: en-US
To: David Lechner <dlechner@baylibre.com>, Carlo Caione <ccaione@baylibre.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org, Chris Chen <chris-qj.chen@mediatek.com>,
 Simon Glass <sjg@chromium.org>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>,
 Lukasz Majewski <lukma@nabladev.com>, Macpaul Lin
 <macpaul.lin@mediatek.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261123-ccaione-upstream-mtk-g720-i2c-v2-0-7d3f843db7ef@baylibre.com>
 <0ad12d83-83d2-102e-4bf2-df4a504cc30d@nabladev.com>
 <11e1b955-437f-4739-866b-26a599d303b6@baylibre.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <11e1b955-437f-4739-866b-26a599d303b6@baylibre.com>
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello David,

On 03.12.26 00:07, David Lechner wrote:
> On 11/30/26 1:19 AM, Heiko Schocher wrote:
>> Hi mediatek maintainers,
>>
>> On 23.11.26 11:22, Carlo Caione wrote:
>>> The Genio 520 and 720 EVKs share the same I2C wiring: an MT6375 on
>>> I2C4 and an RT1715 on I2C5. Add support for the MT8188 I2C controller
>>> and enable both buses. The series also fixes clock gating, pin pull-ups
>>> and DMA buffer handling.
>>>
> 
> ...
> 
>> This patchseries is assigned to me...
>>
>> I have reviewed the series and given my Reviewed-by on 1-4, the i2c
>> driver changes.
>>
>> 5-8 touch drivers/clk/mediatek/, drivers/pinctrl/mediatek/ and the
>> mt8189 dts/board files, which are not my area...
>>
>> Can I pick up the whole series for u-boot-i2c next, or do you have any
>> issues with one of patches 5-8 ?
>>
>> If okay, I can pick up them, or may you want to pick up patches 5-8
>> on your own? Or you may want to pick up the whole series, all works fine
>> for me...
> 
> If it is all the same to you, I can pick up the whole series.

Fine for me, thanks!

So, I assign the series in patchwork to you.

bye,
Heiko


-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
