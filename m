Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE5E606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 02:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m5anh7IE;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=rqgN2SID
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82CE340B40;
	Sun, 13 Dec 2026 02:24:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ajgvAzzcEyLf; Sun, 13 Dec 2026 02:24:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4732240B06
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797128665;
	b=XZGYRdCnbtIwf9P1THQ6GcDg1lcwUgoC7LM1FLXGcioAUsfh3uekX368ToOpzlQ5llBU
	 ATlCbS8wVNCp6PNNaDxiygzKGRmn1gv/8S205mYEmO+Iz4J8mcwd6SFdGFrr96IywqVHy
	 uOHXi8p5OeJwYrsD4361yh6hGai9XOSyBZKeloJc4oU16toFiVpqqz1c+qnDtvt0CVW87
	 LRJAwUeSWD9GaK2Y+d7wUb6jLN/be6m4SZNm5JqxPTp6HSo/0hSD5PHZIJ8+Gb8eGJ8yJ
	 vkRA13OSZJi5DS6NLWKqXNyIBurKXzMYEIrYcoQFjTZoYjpBgau81n4CTbSjAqPYwug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797128665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nuBfQfmB5reijD5FXyvl/OzXtha65hXgWdXewUeU13k=;
	b=iHWUlIu2Y/l4Oi5pjWtR1/WKJA7owC/lIug6cgb2Ac4y+L1kmIBUiUdQMCf0CLc7B/at
	 60cce9sGGbmjq17KHBynSCvi8gDt4bP4re0VmZG5nmBNtagyW6010ODbutNf0AxGZiEDF
	 QV9Cmf6RcTL/QUb6ABrfHO/PfeJt1sh/ktrC8ldjpG0fRKOhzo381xL4C7y06NXPrWzas
	 BUMjNALhRAU1/wT9ar8HuxX4mScTdEg3lVIi1YLP9dH+BywtEg5scVlaUMV9yYC9pZyf5
	 BmP45IySvNHwjgfq9XOt5m4etOtK3b5aCo4oe0nXmtQAfvAKy4A/rJqPn2lGeafNVhQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797128665;
	bh=nuBfQfmB5reijD5FXyvl/OzXtha65hXgWdXewUeU13k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m5anh7IEV3vV6vWYJYc5L4LYOCIdDARwtnWVuR9i1OjUCs/x4LnLohfi+4UlInLEm
	 sTBpbpeilaPO6+k16L7O0FQjCaBZ2Er+85HgCJ+boCSSV+xItLhCCsvZjdiQ2ULoG9
	 QWhJoNvT96+ks8roAnk9e5Xa/RdovYe3siH8GtmEovyziG7/LgBhi+mtEQ4LnURbpg
	 0iZhxKwLniiyxElpxE87HUgcchnwLAYwVQ1XwumvjIogsv6FCZq+FCM096v4uetaHc
	 ddnBtJEUx7E/ouoVpFGhpqqD3CRS6w9EE16fFi8vhrik0FGRgzUqdM7tNEPNY8M8l/
	 wr5MWfDXZhAqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4732240B06;
	Sun, 13 Dec 2026 02:24:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 008532DF
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D9A2540070
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EIYQYUsYx6oN for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 02:24:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E229B40082
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.172;
 helo=mout-p-202.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=rqgN2SID
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E229B40082
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:19 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jn6ZR4H6MzMlsr;
 Sun, 13 Dec 2026 03:24:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797128655;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=nuBfQfmB5reijD5FXyvl/OzXtha65hXgWdXewUeU13k=;
 b=rqgN2SIDj8a5LqitdGVDNfbknlf4jUie8dlYQbK8HoB+3Na/cCH+L+qbog1sdrk/+C12XT
 3xtCsEzVkVdT7cEMH9yGp20JdVkute84Yp9qT8sidLYJHvQF1k4AJgFM/t9ePcZ5wO7jF7
 9mElgrSAulIlLZPkBU5jP+w7IbJxCjUNot68381XkY0rzsWLO/yiI6GCK5+qSXb1CdxVgA
 +tboqcxEW4w56wc4obXt70JGF+rrRgOQoshRQG6+oMpBOjCC/qv48gOgdL9q2Sur+PO1QY
 /rSjp3WAIRqwcz6uVz+RvieSmEsITfp2A43tH0EntmBU2UKQ3npzRnxpU/J5eA==
Message-ID: <99d79090-9e85-436b-baa3-a52d5efeb0b5@mailbox.org>
Date: Sat, 12 Dec 2026 20:31:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] COMMON: USB_ONBOARD_HUB: Add WCH-CH334(x)
To: Brian Sune <briansune@gmail.com>, u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Alexey Charkov <alchark@flipper.net>
References: <20261206091627.3296-1-briansune@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261206091627.3296-1-briansune@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 9c9814f81c06706073d
X-MBO-RS-META: pfdg4fpo3cus1zmay1tpzznz1bi3okun
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 10:16 AM, Brian Sune wrote:
> Add onboard hub supplies, reset for CH334 variants.
> 
> Suppies naming follow datasheet WCH CH334 [1].
> 
> PID_L in datasheet only defines as "follow mode" and default is 0x91.
> 
> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> 
> Signed-off-by: Brian Sune <briansune@gmail.com>
> ---
>   common/usb_onboard_hub.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/common/usb_onboard_hub.c b/common/usb_onboard_hub.c
> index b94101be810..f397e0deb91 100644
> --- a/common/usb_onboard_hub.c
> +++ b/common/usb_onboard_hub.c
> @@ -296,6 +296,12 @@ static const struct onboard_hub_data usbhx3_data = {
>   	.supply_names = { "vdd-supply", "vdd2-supply" },
>   };
>   
> +static const struct onboard_hub_data wch_ch334_data = {
> +	.reset_us = 14000,
> +	.num_supplies = 2,
> +	.supply_names = { "vdd33-supply", "v5-supply" },
> +};
Is there a matching YAML DT schema ?
