Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247D5606BCD7
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 12:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w2wJbtuy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ose51BoC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C28B82195;
	Thu,  3 Dec 2026 12:13:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ARU9CX3hsQDB; Thu,  3 Dec 2026 12:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C962482168
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796300013;
	b=WSC0CPzfwPbMYM3xWPTrhMc9b/WgZMyaeeSBtk30OOyIGAK+GuJJmf0NlFVh/tg6p8WX
	 olvrlFETDhhBC0u/hwzdDnnywXLqaUf97bkmDIBwPfFPnK3WGqdKkLU9NB4XhDApA3Qx4
	 SrzGpZenlUB4FQl9hXP/GWCR+SNbU0m0BNNSOJZeobqtI8AY3/A/o4kf3RjEklfV5vxB3
	 0ni8TMl8g7TsBYNM1t5qJffqwDa3LK1/IztWPVNP41GFVBomZ8ki2vk3K1w1z/DOR51e7
	 yHzKvyMZpOjA+YY5I4SOD1hZQab9j23WxVdRKUJsWGAkyXNvCO48dPmCfk8gKeYze7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796300013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WyGu/+LgpYmuYQHYxUa0m0hnMDxyeA3UfYz3eExGpBs=;
	b=tF3pxFNuhgpLV1bKcV3Ju8kFYwUjMKC+cx1pLBInz/Qj0U9IaYuzhlPe2jWLoKOr7UDY
	 sJIww9iJbt4tsWeGXpjUyYxdRINu1hc95eLVt4MxM477FAuV6hbQ2HgEKixicY9Qx4h8m
	 Nxa04QfF7rBtF7hgIgi2JvU6DYNXrQHQbmbK1H/1olROJqKfnbssMXJwIHV4W7dvcJYso
	 YpUPuS1oNehbYXXex4iZiIPqyYYtC+3HhY6K/xR7ka0HiuQePnokfIOAM9sNXZQTq1SiD
	 RVn++4Va4JJPxOOJzAVUqlLopLxjx/Mu+nLg7yNk4YGzS2V1G5IjVxEG6RMbRgsP2fw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796300012;
	bh=WyGu/+LgpYmuYQHYxUa0m0hnMDxyeA3UfYz3eExGpBs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w2wJbtuygipn/fBk0r9LGs3OiYsgFkVYotjGMecbD9sz5e2UqpC65iqVdP+8vdwAF
	 iSLxpXNdL8Dsab/N9Vrjw2x8exL2zOByHJlu2sloCY/Ljqgaqicp1aSY5QrKksqduu
	 25iuGmIn4L5OXZT8cx6SuITKlJkcQdc0p81LDDuxBxrg1uDOaBNy74ZtsqHr8Eret4
	 XkrE4o5SYVOoljwWR2PCVL5mLsAuQdPLA42B3nrhXwCLLPbhJVHYf+CtnmxMzd/C8b
	 1n3hROsIg6PV45n7WaBWDoT5HQsCBJdiU88MAN3o6z/gaU8SkzDrvVWJNGDHwiXFWv
	 z4M5uhORMGyqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C962482168;
	Thu,  3 Dec 2026 12:13:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 569A640D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 12:13:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 485AC616F0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 12:13:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jdyPjOVNLdTg for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 12:13:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 932796141D
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ose51BoC
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 932796141D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 12:13:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DD2B445018;
 Thu,  3 Dec 2026 12:13:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2831F00919;
 Thu,  3 Dec 2026 12:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796300008;
 bh=WyGu/+LgpYmuYQHYxUa0m0hnMDxyeA3UfYz3eExGpBs=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=Ose51BoC1omWNzt4GMpDGQ+mOwE1r4KBtbJbiu4FtTxn0L7bxCEht51pTwBqvSDPv
 orK8DkBrnWMzZrWCnEQ3LjHkRB0zU3SBsPbSO6o/jsCQ8SkT7UXuHJmt+TT5AvJDyL
 7fUWc/2v4ZWN8KckD5SX+JxK/L45KqeYXHNgazHp0YZ/omgt5YOTF+Y1hi4LlknMy8
 DQAFhhrFHWQmrhSbt0dVaQy2yjK3p8FNTvyEBLAozmluYi3TC5JUZENZt3Wypz34nU
 JXR/AFGZk9qbeRFkqEc5o72sJ5guqKlnHeK7csVDASHDVfC/8//gGAJR/va8XLTYO9
 topZXnGf1rSrw==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: David Lechner <dlechner@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org, Carlo
 Caione <ccaione@baylibre.com>
Subject: Re: [PATCH] lib: sparse: fix raw chunk bounce buffer size with
 large blocks
In-Reply-To: <1bba8113-299f-4c17-a74e-fc02d90ea48b@baylibre.com>
References: <20261117-sparse-bounce-buffer-size-v1-1-bb0c4f7eb99f@baylibre.com>
 <179569064498.2141121.9269220371335043325.b4-review@b4>
 <847b94eb-3a19-49b3-aaac-f072212a3feb@baylibre.com>
 <1bba8113-299f-4c17-a74e-fc02d90ea48b@baylibre.com>
Date: Thu, 03 Dec 2026 13:13:26 +0100
Message-ID: <xhkdb7bhq4l5l.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 17:44, David Lechner <dlechner@baylibre.com> wrote:

> On 11/27/26 10:33 AM, David Lechner wrote:
>> On 11/26/26 4:57 AM, Mattijs Korpershoek wrote:
>>> Hi David,
>>>
>>> Thank you for the patch.
>>>
>>>> Limit the bounce buffer for raw chunks to 8 MiB instead of
>>>> FASTBOOT_MAX_BLK_WRITE blocks. That is the same with 512-byte blocks,
>>>> but 64 MiB with the 4 KiB blocks of UFS, which is too much to allocate
>>>> with a small heap.
>>>
>>> Have you tried to increase CONFIG_SYS_MALLOC_LEN ? Or is that not
>>> possible because the system that you are testing does not have that much
>>> ram?
>> 
>> No, I didn't try that yet. It should be possible. I will follow up next week.
>> 
>
> OK, I tried it today and it works with bigger heap, so we can drop this
> patch. Thanks for the suggestion.

Thanks for reporting back, I've marked this as "handled elsewhere" on
patchwork.

Regards
Mattijs

>
>>>
>>>>
>>>> Fixes: b1aade87ca1f ("lib: sparse: allocate FASTBOOT_MAX_BLK_WRITE instead of small number")
>>>> Signed-off-by: David Lechner <dlechner@baylibre.com>
>>>
>>> b1aade87ca1f purposely did this change to improve flashing performance.
>>> I'm a bit reluctant to pick this up without this being tested (see if it
>>> causes flash time regressions or not).
>>>
>>> Did you benchmark anything with this change?
>>> Or can you justify that this should not impact the performance on eMMC?
>> 
>> I just did the math rather than benchmark it. Assuming eMMC has 512 byte
>> pages, SZ_8M / info->blksz = 8MiB / 512 = 16KiB = FASTBOOT_MAX_BLK_WRITE,
>> so nothing changes there.
>> 
>>>
>>> Thanks,
>>> Mattijs
>>>
>> 
