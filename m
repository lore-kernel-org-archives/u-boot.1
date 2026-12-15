Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C17606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 19:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fuYFriG0;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HFjK7SJv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1975B60DA3;
	Tue, 15 Dec 2026 19:16:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l0NpQrLgVXE8; Tue, 15 Dec 2026 19:16:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C4EE605F5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797362204;
	b=KCWpSKFRPHK5id7pHdEWgb4s6s3vQO+td/MeSYyjLZ5IBFN9vKDWjdDt4hoKZo0cns7U
	 KlCnhs4i68zTZV3jpVSUJsktf5JKfVtLcinmku03p7/hFRG7+6sZz/QACI/W2DyDDeH0B
	 cSEbNWjrDPmMUmMDeckl2NwmfcI6cZmD+Ec86fb62GvwMKbCcuDq23AgSo93d/MW1zyRS
	 cLHwgROx25Ega57uORAzqbpWNyY3U2phqdhT4SYq0Z607wm+0azHfgNGkXz8xBJDRQIWQ
	 QwQ1EdNOt6m3/tCGktcTzHRSQ6b99ggH2FnMi+MY/hACE4XZ7uBzmpZluBBqU7YPG3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362204;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UM3k00ncdEYMnD4IZoxn7n6SeYMP41Xgjlcli4MPkuE=;
	b=EkwGXb3QTBrZGTWegumrPbt9gBB2MjP93RLsCQoQd8Mp84tCLMEMrFqp3pyjrehO6wnu
	 oe8XJpqDn4yF+hgCx4XxmJq4DUAJsoRVKwL8VI7sXxL6VeVuItEvu8CtAb8IEzFN4xRGV
	 /lt34Qm54Bf1zlz+cGZs38HzIEik2IMa1HWwaamwhzk1gIcpDjBD3M7aPMoAeut9IBGvi
	 hETlRDX1CGuaUlghYjbl1KPZqIOk+5GXU6NbMIMOflkRmIT6+3Sg2C6jCxP055mjPWXw5
	 /7UlFVaVbBuy8ZtWxIrEyBtxoPuaz5ivM/AXrOQUz5e/2ifGnX3ihzb7ORZvsGiNnqQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HFjK7SJv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797362204;
	bh=UM3k00ncdEYMnD4IZoxn7n6SeYMP41Xgjlcli4MPkuE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fuYFriG0f2QpJ4KwkRuKkOTXuNfQeWFBrl8ndpGgY8w5QDt6Ar29StVEJ96LmQgi8
	 q1vmCAE7vXIonL0p/5ItVfy4kD00zvYqq/T3x/we7jGuQl5deB5qQnk7dm1GKT41Xw
	 tfRuVAcvbSiwHiwnm33G1HSsm+KH/2uKCamaXVJ6vtoOdn86uwK+UJrL41j55ka3xt
	 dxqk9/QY4cSwaCkS3UGpJy/plrWABTlGV0YrgKkv0zJxO/bTxpiYfNQjRobYo4QF2J
	 uIE5A2i/4/8+EmYDgpaoeJze7AoNjnA7AQsPk4f2Nz/kPLKeHukOeJj8pfhKrUnAIo
	 bC5Ib98OioUyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C4EE605F5;
	Tue, 15 Dec 2026 19:16:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C4351BF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:16:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5DBA3605F5
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:16:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K9i0BgV1ZE-E for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 19:16:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AD38E605E6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2d; helo=mail-oa1-x2d.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=HFjK7SJv
Received: from mail-oa1-x2d.google.com (mail-oa1-x2d.google.com
 [IPv6:2001:4860:4864:20::2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AD38E605E6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:16:40 +0000 (UTC)
Received: by mail-oa1-x2d.google.com with SMTP id
 586e51a60fabf-483d290f398so539678fac.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797362200; x=1797967000;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UM3k00ncdEYMnD4IZoxn7n6SeYMP41Xgjlcli4MPkuE=;
 b=HFjK7SJv3s3qUO52ELBZONNtL6Zvgh4Qf0WfBuwitopkGlAmnkOQG7zwjg6mZFjWlI
 YFD6rH7XG+6DNaW+SiSA0+nmcLfvwPZ4H5+cgY1+FGToYD3rCeHGYZO8Rpf5hMUEMq37
 fe0FpCrCdO73z7ckeDTTMNcAftiHohGK0VpfrMt/2rH+BJHwsfsJ+kOvqu7vJH9h36BC
 A4L9BxKDHduZ+EiHsurQ7Oqcs0W4R4SRAtNHtDedNml9ZukFC7ixZf2+d6DGHbSD0E35
 e9ZGP0eWvWpi+lblx7SLknX911+gJResfca6PDGPdgZo6r0SwHbgsAK4NJ4T83gHEEPu
 wCTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797362200; x=1797967000;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UM3k00ncdEYMnD4IZoxn7n6SeYMP41Xgjlcli4MPkuE=;
 b=llbNgjb1TdvOVv7gQlRC1aCrm02fksST8Zj61ndn41DGYFC4vpsJwf45oGr1kMQMH0
 +uNIRt0yknFCAK0cCxJrTzs2T5BvvOBPbrxM43om4PLlb9UGvspJXtZZWI9znoIPLq9G
 r/RJWtmfX/953g04Co/FdbZ+rPpdJRKoG0Ezt+EgYiEIPu5Mm7sJ4EnSMXGA4X/uN1kx
 89Cd/u0LMcocfctfMBYig+k5H3ZmI52KaD7BRl0Y9v07vv8bqLOb37xqYZXZIJFEBeAo
 auTkyr55tJ/tf78hdGoU9NC/z+fIRjYY9OFYvnKT4z3vbbKcM0O5Q7KhyDsRRmB+bF3S
 le3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGad95AcP4QjMnMZHlJt+J4WCaZzR6M41kmGTQ0P4gwe4sm1C/L02UxBnSCJr+PC4twk3dmNGw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF4Ei+EJpAog90IOJ3LZYSMiJKtzonX0ZosL7JdBLhCMPMismBp
 Ym1zUIfDUh9KlfeWg9pLhKjByw8xVSz8AXRI3aITxXxOhpS5sdJ1qZTYG9XgyT2g+Lg=
X-Gm-Gg: AZFdTZc+0z5ZN8Rv2JAHxZ28cCDbp1jToq0wDu3S40XdwLoQAqODowkVzYOF4bS39vJ
 zLGubpBJgWh+RzlPlewbPUhawyUcoHbTB+vkqIQFNrBH1TqH9SF1Z25zhVt7VQ+DxiVn7YY15Xe
 oVRDPVcsx0/5ApWgvKnP8bFb+JryNj1sAlYUmLZp6C/jY78yAWWO+xGeUQbOmAe6wJ8jFa8bcMc
 QWYHPy/D33jGaN02yR8CpPpzsfuaQtVNCmr8DCWWsxYbviN+JUpNY5207/GBEuRsksBT+9K4GTD
 XhYhcXb4IGcsB3S2tdlB4eZyRwuqW/euvrAOkSPqdm1/Cy5vcLa/wR20CChMIiRn69MUEMEFJdi
 JzlH3nkQf4JhJkPN9dTRGLivIIMj5nExKrZlKzopWVRF0fdM6YRvw9//Bq1U0DYU+ohZqeoFkMq
 pODopCwudzVwP+t6WCVpk8ajuskioJNCYQBiJX0jaxu6LlkLnIFHUdAKIaMLOy8z43cgdPgOekI
 aYHDR1poWgTHECGKzBoUMbLo+Fa8v0k6EQneN1/efPMnFNwFhDY7epLyxAIfXszAQ8MJlsD+uCg
 Qn5IiB5praTnd21veHddRzwW7DmPKfNgaZOsU1BIh1A4EdC5bVWMrrOlD3E/d0mSGVYkHGU6rAk
 PiITPVmiXKVLxH/r7gfY8ZnCy
X-Received: by 2002:a05:6870:a089:b0:4a7:233d:6b8f with SMTP id
 586e51a60fabf-508c6056e9emr663083fac.36.1797362199576; 
 Tue, 15 Dec 2026 11:16:39 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:aace:f8aa:bd9a:c085?
 ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506b5d06f1esm2259405fac.2.2026.12.15.11.16.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 11:16:39 -0800 (PST)
Message-ID: <8b53364d-5c55-4f68-ac2d-3577725f7593@baylibre.com>
Date: Tue, 15 Dec 2026 13:16:37 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] drivers: spmi: add driver for MediaTek's SPMI PMIF
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>,
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Julien Stephan <jstephan@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Michael Srba <Michael.Srba@seznam.cz>, Johan Jonker <jbx6244@gmail.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Joy Zou <joy.zou@nxp.com>
References: <20261210-mt8196-spmi-v2-0-430268fa8342@collabora.com>
 <20261210-mt8196-spmi-v2-1-430268fa8342@collabora.com>
 <bbc96d0f-9877-488e-ab91-f8191e3a1681@baylibre.com>
 <2a06b211-1952-4567-ba7e-7e652a3c64bc@collabora.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <2a06b211-1952-4567-ba7e-7e652a3c64bc@collabora.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 11:27 AM, Arnaud Ferraris wrote:
> 
> 
> Le 14/12/2026 à 22:28, David Lechner a écrit :
>> On 12/10/26 9:35 AM, Arnaud Ferraris wrote:
>>> This driver (ported from the Linux kernel) implements 1-byte wide read
>>> and write operations for the SPMI-PMIF bus found on MediaTek SoCs. It
>>> currently supports MT8195 and MT8196.
>>
>> It looks like there are some differences between this and the Linux driver.
>> If these differences are intentional, we should say why here.
>>
>> For example, Linux has 84c72fc05f73 ("spmi: mtk-pmif: Add workaround for
>> FSM lockup/error in read operation") [1]. Do we need that in U-Boot?
> 
> This patch was merged after I created my driver so I missed it, I'll include this in v3. With it this driver should be functionally identical to the Linux one, unless you spotted any other difference I didn't notice?
> 
That was the only big difference I noticed. Other differences looked
intentional to keep U-Boot simpler.
