Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24EF606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 23:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y3eB4Wr4;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=UUtGT0Gb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8FD7F607D2;
	Mon, 30 Nov 2026 23:02:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yH1qmbl6RpnE; Mon, 30 Nov 2026 23:02:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E6A06607B9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796079722;
	b=T2ATm5PNYqKiJdiPrKETuhxw5CkP6JMgAYRIs3b/M8bvuj2gxMgRNs8AIznU83QDK9tc
	 MimHMaIEMC407e1motm4ewQMGiM9/348p8IRf5safiyJCcWO+3AH1qk12jto4BJK9AVlQ
	 4XDQSAmkficp9SW0Hsnk4oJECd0pppkdNyj/JTzYCLHagYbrukwmFyjgZ3ueg6l6Sh038
	 cQ1rNyaCu08b1Awne5pwyryjvsm94BPJVYvsKdQ6vFuEUIOLTqWvpWpTzWGZS0P9A/lvT
	 vSpgN8NdDPTW9P8twQ+ByftuSlyDaYp/MiflAkqmUm249fOvHcg1SIV0DeVwknfKjyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Zz77pXLo3GLxb1RzrXap7VpfAxsgfaKLk0yGjIosr7Y=;
	b=SjREapantYPuvl6lFBXMBJaGKuPZyNJ6lw0JMxJhhfK4JeUg+2QcbntunddTvtgHQZuM
	 EY2WEFA9TTXNzWzQiCvM4PFpsoWASBoKdQQcljtQZ/I5f66uQ+VRpHq7BzEe7jSEWiZCK
	 g+56HAoKg4F6KyVP9oBl3axbciPp7DtLsSu0DXSDBDc1oJ0LDMfXxVHlFLI9UeW+K4GLk
	 1m1wCS4KBRdXGaTDSbkiTrqepo4zQKtsSF1M5jsZpH3RWvBzsbWpl+2KPVhRPpBOCm9Vu
	 A4SVsxdgAKz4T388P2NxtGu5gxHD99kEAsCDhtxjsDSqGm2CKpe+H9JZ/diDFCMZ8mg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=UUtGT0Gb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796079722;
	bh=Zz77pXLo3GLxb1RzrXap7VpfAxsgfaKLk0yGjIosr7Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y3eB4Wr4jXtUiYR3QbGrzjurrehU6bmB1YCgqz8VZCGQWy5CSTaa6CqWcae6YQ7u9
	 xdWi1enSIsG9h2wudFKl9cVmpETXmqZXw0CF1ZL24yQ9mDOtXMmOhXDdmuGbwdLx6M
	 M0R8R3bUi/bXw9y3SzUMNXVD3hWZHteROXnR4NdONydk9od3x/w3UlW0FBQrWCdsaD
	 Ckj116lIyJlUTQKNbkeNXRBaLdNhXZsAJ/0zOhn28h7C3wMIGQoZYIAacx+Mlif3N2
	 nha9MTn+70movJOpleRky210gAsYm+4zjtRZ1P0hL5nRQXhADOR2pvsgWHdJxgONLP
	 pbAlCoo4Q4TGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E6A06607B9;
	Mon, 30 Nov 2026 23:02:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 59A3349E
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:02:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4ADE6607B9
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:02:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mZWS_DZTXwpt for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 23:01:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E099C60708
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=marex@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=UUtGT0Gb
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E099C60708
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:01:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6E76D109608; Tue, 01 Dec 2026 00:01:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796079712;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=Zz77pXLo3GLxb1RzrXap7VpfAxsgfaKLk0yGjIosr7Y=;
 b=UUtGT0GbZ5hBG/0f+gDV4Jj0MYVDNa1xtkqoOXOREGw3DgasBBXmptkhVjqhCs8xozmO6I
 PTgXhDT/mlXqJanD5q7/bgDR8A5hQd8iCozz/fNl3WOzgUemuc1WigV1CjhuWqLgg8uYc4
 r8MQ47EytCRRXVDZc7K4/ivIAdKkjJmUefhnnysCA7WmzMpQOEjfCauDOaZslEyGY6jmF+
 yMfkJbHeuQRwPIqktnxzsOYWQCVXw0KDlk/kcXpgGk48dE+wjC6hxQudFMY5n2aM1toNh7
 Rp3OmD5F3ReEAOehjCWgHcUf9Of14i1yXasN7XYPRtWHMiYYhZ2w9o+Utc/vWA==
Message-ID: <a843be44-f58c-4694-bebc-9a14394debd9@nabladev.com>
Date: Mon, 30 Nov 2026 15:39:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] usb: gadget: Add Renesas RZ/N1 USBF controller
 support
To: Romain Gantois <romain.gantois@bootlin.com>,
 Marek Vasut via U-Boot <u-boot@lists.u-boot-project.org>
Cc: u-boot@lists.denx.de, Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@denx.de>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>, Marek Vasut <marex@denx.de>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Kever Yang <kever.yang@rock-chips.com>, Peter Robinson
 <pbrobinson@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 George Chan <gchan9527@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Ralph Siemsen <ralph.siemsen@linaro.org>, Simon Glass <sjg@chromium.org>,
 Peng Fan <peng.fan@nxp.com>, Kory Maincent <kory.maincent@bootlin.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Kuan-Wei Chiu <visitorckw@gmail.com>, Raymond Mao
 <raymond.mao@riscstar.com>, Stefan Roese <stefan.roese@mailbox.org>,
 Philip Molloy <philip.molloy@analog.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 David Lechner <dlechner@baylibre.com>, Julien Stephan
 <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>
References: <20260723-rzn1-usbf-v3-0-34dd7c4ddd99@bootlin.com>
 <20260723-rzn1-usbf-v3-2-34dd7c4ddd99@bootlin.com>
 <32d38204-8f6e-4a56-923e-b73b08eec87b@mailbox.org>
 <31ghNLzIQOah4QfwbFFCUw@bootlin.com>
 <8ac0dcf1-fb31-496a-b141-35d77983c3f8@mailbox.org>
 <20261130135242.187599-1-romain.gantois@bootlin.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <20261130135242.187599-1-romain.gantois@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 2:52 PM, Romain Gantois wrote:
> Hi Marek,
> 
> On Fri, 24 Jul 2026 17:19:24 +0200, Marek Vasut via U-Boot <u-boot@lists.u-boot-project.org> wrote:
>>>> Also, can you test whether 'ums 0 mmc 0.1,0.2,0' works to expose eMMC HW
>>>> BOOT partitions and HW USER partition as three separate UMS devices over
>>>> the same USB connection ?
>>>
>>> Sure, I'll give it a try.
>> Thank you !
> 
> I've finally gotten around to testing this. I didn't have any usable
> block devices on this device so I used blkmaps instead of eMMC
> partitions:
> 
> ums 0 blkmap 0,1,2
> 
> The three block devices were exposed successfully over the same UMS
> gadget and I was able to read from them.
Thank you.
