Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD05E606A327
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 23:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=x2OyQeKM;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=pyk+IYJz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0624B80D2C;
	Sun, 13 Dec 2026 23:22:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kaYM5eDVxF_x; Sun, 13 Dec 2026 23:21:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0B2DF80CA2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797204119;
	b=esPTM5JJZOHst6nRrMZPgxybvQ/sy06bt0UQRfi+tu5nZFUWvVVoo6/JW0g8TcrBlph9
	 X3QZquqAD1TSrLUUxCVN45cCXEd1k9huEFuE/xIs7l9z/BJ++OVztCrwpio8OjkRnzRn2
	 mo/1/N3KOt15liFmGaWex4a1q6zYHZi32FNAHevcmWfgVo+8YkOUZmnsrn/GGhR0czfAU
	 QTNpEC10BssLKXX3dehVzae3Uf6qJBX2sRpWH+qsUSAxeq14A6+Mv36MBhFYNibDeiLvF
	 +nLlg4IGpZ0zR7n8xY+b/qmTG1EEhQLGYvOXQ10ZIczvwj1CKWmSG7pJD/puU1Wxuvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797204119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CNZENxabbJXo0MRf0hnOczkqEfK3qMaHOnKtABQLvZo=;
	b=FrHTvreU4kFzga5WD55ebyCDTcTnVTa/4WXOyZayUxgcMkK9pnnX28crcmeTiUE25+xq
	 eitZXCZi08BvvmKcFmEm3WIeuaNbrwkCD67PFM76Bkpi46h/OC0y7/8mJnXWmhZ7g4Yqv
	 4ASfl9/ayi1f4qj6Qg7r+wMDdVAYDoBLdDLKVEp2zHkOpzc5+h4qvK0RRvsjJGO8OCTA4
	 xOA8ntjJMk+djORaBOne0/f4sX4RHKXLfTumsLd03Sdwn8a5t5pIY1jDuqU+1H3AfMV48
	 fGJbH9vkcgYnEZiLKkkHMT0tLFv+W7ziYAG2Pmi0Jva81mlravKvhIjcApDLsy0TIyA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797204119;
	bh=CNZENxabbJXo0MRf0hnOczkqEfK3qMaHOnKtABQLvZo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=x2OyQeKMLURjbX/KXTQqtDFfgazjTgAdxBdrceVIu5cy38iGD/S4RfHzvYaiSt3Vd
	 CzWbiwoE3KU0UcDrVUokXg70BtdvhAwhQXfU7KvyiTcs1mvD0d5Mf1xVplcDDw3VO3
	 W92vAuNv24KLjgagShTPvOt4Ei06Qx4vS3RpKOSD/AjC1xQFJvPukcFCINtSZqBhy0
	 q6lCcnBuvxrYxTAmqMhZok2mdXiv3D2HuHxMHQtnxUD8qie20Ns1y+G3JWDaW7ZAL1
	 GBHB6zbDIxIolw+61kiiWhh8skSumeEuq80ZYT9bpGpO+8XYk6zEsuc+6ArXMYMxzu
	 ded/Pi6pChGgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B2DF80CA2;
	Sun, 13 Dec 2026 23:21:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CEDFA364
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 23:21:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C05D860645
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 23:21:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zQe6H8VCXWiV for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 23:21:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 46F3A60604
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.171;
 helo=mout-p-201.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=pyk+IYJz
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 46F3A60604
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 23:21:53 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jnfTV0r6LzMlgJ;
 Mon, 14 Dec 2026 00:21:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797204110;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CNZENxabbJXo0MRf0hnOczkqEfK3qMaHOnKtABQLvZo=;
 b=pyk+IYJzReRf3OjG8OWdGHzPUuS+rxTElYyNi9C3x7AHp7F+ZlKAt3ayu2UgdxX7tnrNee
 qVV/4cmVbvv5phHprrdLt7tPYxM/PN+DWUoQ9pz8Dy7D60SjhMT0MjcqLTNiP2gneJLJCe
 NAa/kNmXpZOn8fTeq+9B0fc9WCR44dDs5SxXgn/VIpx9E4y09k1mE0c6qgWgH+BVnafx1B
 cf5YCRBzYSCIUdd7IiNkviD+dYvyy+f7tjKL2hoyf2T0PB1EoSY8K01dcN4JNKYck02rJD
 bi/tjF72pDf+x31nUQyf8GNY3eREQty3r2SzhFW0k5EDoZ0mxSEOzpXhH6iIgQ==
Message-ID: <ebed1c71-2c07-4994-b59b-eaf2f4a837f3@mailbox.org>
Date: Sun, 13 Dec 2026 09:36:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] COMMON: USB_ONBOARD_HUB: Add WCH-CH334(x)
To: Sune Brian <briansune@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Marek Vasut
 <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Alexey Charkov <alchark@flipper.net>
References: <20261206091627.3296-1-briansune@gmail.com>
 <99d79090-9e85-436b-baa3-a52d5efeb0b5@mailbox.org>
 <CAN7C2SDfKTv9H2H8sJPPYjpWtSACMcdX5yUsXYC+qVYGoCyY5g@mail.gmail.com>
 <CAN7C2SBEfoohUO64J-ABtnpUp=2kCiDeuG=vwNuO0WQiLK760w@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CAN7C2SBEfoohUO64J-ABtnpUp=2kCiDeuG=vwNuO0WQiLK760w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 40bd10e9d72e355b2b2
X-MBO-RS-META: zzztngwm1qdonx83r9ht1gcubgrd1nd9
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 3:47 AM, Sune Brian wrote:
> On Sun, Dec 13, 2026 at 10:37 AM Sune Brian <briansune@gmail.com> wrote:
>>
>> On Sun, Dec 13, 2026 at 10:24 AM Marek Vasut <marek.vasut@mailbox.org> wrote:
>>>
>>> On 12/6/26 10:16 AM, Brian Sune wrote:
>>>> Add onboard hub supplies, reset for CH334 variants.
>>>>
>>>> Suppies naming follow datasheet WCH CH334 [1].
>>>>
>>>> PID_L in datasheet only defines as "follow mode" and default is 0x91.
>>>>
>>>> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
>>>>
>>>> Signed-off-by: Brian Sune <briansune@gmail.com>
>>>> ---
>>>>    common/usb_onboard_hub.c | 9 +++++++++
>>>>    1 file changed, 9 insertions(+)
>>>>
>>>> diff --git a/common/usb_onboard_hub.c b/common/usb_onboard_hub.c
>>>> index b94101be810..f397e0deb91 100644
>>>> --- a/common/usb_onboard_hub.c
>>>> +++ b/common/usb_onboard_hub.c
>>>> @@ -296,6 +296,12 @@ static const struct onboard_hub_data usbhx3_data = {
>>>>        .supply_names = { "vdd-supply", "vdd2-supply" },
>>>>    };
>>>>
>>>> +static const struct onboard_hub_data wch_ch334_data = {
>>>> +     .reset_us = 14000,
>>>> +     .num_supplies = 2,
>>>> +     .supply_names = { "vdd33-supply", "v5-supply" },
>>>> +};
>>> Is there a matching YAML DT schema ?
>>
> 
> So far latest U-Boot only got:
> ./dts/upstream/Bindings/usb/usb-hub.yaml
> 
> There are no other onboard hub dts examples on the current YAML.
> I think it is better to follow the old style and this hub is very
> basic and does not have many fancy features.
> Meanwhile the current YAML also only gives dummy examples on both USB
> 2.0 and 3.0.
How do you describe this hub in Linux DTs, so it would pass validation ?
