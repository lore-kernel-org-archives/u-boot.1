Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969CD606A691
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oXQ/nKVB;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AJSlrlKp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 631CD81E72;
	Fri, 18 Dec 2026 09:57:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hakCMXic3eEk; Fri, 18 Dec 2026 09:57:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BE5F881EF5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587819;
	b=J1R+/6ic6aoQYG7uJHMPtJJEz5JRI8grMgmB78Awmlqt1Mmu4palkFmPmp2De1E6LmLc
	 E4QXrioaGKXYY9MhHjUTusLnHwBwLKFLIqGVQYtVau7qdRXsuOj/LLLJCxBkUmWVpXiak
	 5pz8lrQYkXxUZmLBzwlVMt+vpXMw81TRmdR6jGHCNrBOHA+TVsU9ibdJ4CRiTKdaR/BRV
	 h08HandC+5/Vd0DtolVrVJsnxwZ6QEumlbhMUulPGr+yuVAle8wFw6HO960cmAnXKmXlO
	 ijcPk1/6a59eUD1zcsd42CFg91tFecm+2q8snyg7sTxs2yQgrCJPWg2ysdaykkU96qA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587819;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=z7Z5eLFT/NKxFJJpLjUP4sHKf5O3853dQDEVRzT4CRU=;
	b=JMlLuoOsdM//InWC6M16rgi1Xk3se9Wo+mbcViTftdn6kB24VNU0G0xpBZJDRgXdPguH
	 JSph/NYFVdrsRaQz0NfdZgDDGygMzdrKvCYFUmrGmKi9efTpbXqHfXkeEmd7/M1YdHmO2
	 qrE5VqFWcfJ/P2VU0SMEm0i7Fj9bR2KerCRtwPf1Q7QwYJX0X4VUEg7XjlxKI/DqFWb1K
	 RtZI1ccjSWP5OLl06eH37R6pthEsbTAlTLZLoPGsuuwF1ld2jZ9Asyi81AoiG94ZZ2bjZ
	 GT/dAJP0acUD2iaDcEoIFdj01ZBY2jasiGRiFmLkGTdnhTG+UXbfKjcHEtABh+XMKiQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AJSlrlKp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587819;
	bh=z7Z5eLFT/NKxFJJpLjUP4sHKf5O3853dQDEVRzT4CRU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oXQ/nKVB2IuFfjeOwJxa+Z0UqddhK+jtVXUiw0ZKj/0m4Vrv8GbYehTnT4fTgWCSa
	 SOOm1vg4Gxqh5WZDY1RI1xD8N3lA7N1MFQl81sUGqIyn71jgBalbjtndLTFqWlPPXc
	 r9oQ7WKCURBWH51CyFYN7TaQ+vUoh5gxXlo3pQuaOsa6zbtA4BoWBHqej/Pf7r4SH4
	 /+HA6DOa8OwrSptxpLyxmDOoQjagffifj03t1wxk4gulLCUUHYnFlOGw4gSdQfApin
	 XoQVIeuoLN3JIkhSF2PXqmmOVR0uINehmQdbgsq0PS1nqQVJLKOa3b5AWhXVJylr4A
	 7fFbvLIUiMJrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE5F881EF5;
	Fri, 18 Dec 2026 09:56:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D7171BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:56:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6370F8212D
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:56:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PxGinMrXt9qU for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:56:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8A17F81EF5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=AJSlrlKp
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8A17F81EF5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:56:55 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso795154f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587814; x=1798192614;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=z7Z5eLFT/NKxFJJpLjUP4sHKf5O3853dQDEVRzT4CRU=;
 b=AJSlrlKp293NfyNG+5Q49m/bUaX+qtWpiSZMJ1a8Hzmy2VuElH1G9EAETwWDpAUios
 kplrQ4X65z2WdSLjGpIWTgdDeKdw1YVtH92zZa3zI7/gS8fZmPOuB9FISoCOoj3sN6aI
 DhpvoN7NIj1MVJv2ZYwPSs3ZYRxQ1FxGE94JJvfNhiZTc+zwyx+QT6K66K2gcoHoHKEt
 lG5qMN8sfWYBl4g6EXot4l3Fvkc1X4VgKwOxUKwp+iSZ7YOO19QMQALEI1KrLeKMclBN
 MR97B7PXUHfT8qkGwKhRLak2Ylcw3ZPTMRRp04ZvvdgFGCnUqkxeyqk2Sl4RdgF5wO/v
 BA1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587814; x=1798192614;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z7Z5eLFT/NKxFJJpLjUP4sHKf5O3853dQDEVRzT4CRU=;
 b=dJcLdrvfXGDqr2s1CgzIxWzBvoAInLs+VEI5C2+k9bnHf2ahqOD0MkIG4L0TJCIa7x
 4Lyxm7+Y4yesYrp3dhbaCpNNnHgm1FFFaOYZiVtAdblnxCuCOfLEUpyzlz9dkHpnoKOA
 TNyM+UQJWxyj+d2/C9he1QSdv+3150p34LsWa4aPk7n8wnUxDsLd+ASAJc+kaodDrLMR
 QTE+NLudNBAYTOSuZYacISX1WUH1DGNuIz9ACKFF3lVIfLOzD64QM5fsUmQJxYmX1KTu
 eL/6JPczrJx23JSWsePWf9sDF8wu+q2xLmpabWqvAvlBQ80al+ZKLNqBSqbr9nppXbtf
 2Klg==
X-Forwarded-Encrypted: i=1;
 AL+hErFocdpE/YF/A2UqVB6h/r1GrdpJO9FnPfXYOnmPCSEQLVSP9tW5b8MD4tKHnsLXMlnhj0iOPMc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGqUxRIcMaXsj3tlcvtNhOia4lEdB6PrP32GrQIXSug9LY73itP
 6RmJ1QcgbMg0Bf4BE0p4Psvoa811LKaf/FQz6MS4bbfhrL9w9TMZWzmY7daMD8KXXuLJ9TBKEGQ
 KExob
X-Gm-Gg: AZFdTZfP1dMca8nPiJev6qHjxFJy//9GkPCpkl5NVGwf4odnHho4/K/ruxPD8EDIi5c
 pAqsHjyY60wuDC9AahYOr5ETaHeeHJDaOQOXxUTXzQeHV3H/c03K+yf/K9a+WZZ/3WX03lanwlC
 sKGgDp49yokMwGsxawhmsMwBj1QNkPX5S6qEYULPLcVW9ywYMAzWyNzaNLr92xjeZbK8UbJRMSf
 q6YqEunKPxGo/PPvN1d4+hJAdqZf1nradrgJS5/nGxdm1Jpl1FrRVY1NQARvdGzyFsmXcSvGnBw
 0ONBToTYrYYAfH2mXVqRiO5ZUzIsZpl+ZVypaBBW0va3XLgc7wAODXVjCkcVNfRG7lnrLW3ts1g
 zN4ML7j5YeQQGQvgjQj4+PLaclC83x4DL6bVMxyb7v+JtLzbZaTrdZQzOXjE2wNlNqNL9R8xmVf
 p2q7oWcl9+q0tfpamLQ5yik1W/fiUlVpDYOTSKkSvNM4/JvkMenEYxeZQH812/TkfE8PKAk4/ne
 qpmeGtdycoUlQtYHPOkQeDdYeoUPZchzlpWRXRYKMhlN5MtgsclafWAlH4q/cU9nTabrsEJLggT
 Eg++/aHpiZ3kgFfZATsJtnCcghKypBNVsV1my3j+YOpfWYH71yHdKMxvtmzxsVGtPR0k5PdFNX4
 iUGBvpg==
X-Received: by 2002:a05:6000:2b93:b0:4aa:842f:5f78 with SMTP id
 ffacd0b85a97d-4ec1da7ebe6mr6220041f8f.46.1797587813886; 
 Fri, 18 Dec 2026 01:56:53 -0800 (PST)
Received: from [10.1.5.134] (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec982a2dcbsm7929599f8f.57.2026.12.18.01.56.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 01:56:53 -0800 (PST)
Message-ID: <ff94f908-b3d2-43a6-b2a3-931fdd554e09@baylibre.com>
Date: Fri, 18 Dec 2026 10:56:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/11] env: flash: Add env erase and enable it on R-Car
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Johan Jonker
 <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Bradley Morgan <bradley.morgan@linux.dev>
References: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
 <c22cdff2-2e8a-437f-8322-43f1b382e238@mailbox.org>
 <2c90c39f-ff53-4641-a7fe-a9cefd5a01d4@baylibre.com>
 <a56609fc-09e0-4132-b1f3-f06e1089b49d@mailbox.org>
Content-Language: en-US, fr
From: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Autocrypt: addr=clegoffic@baylibre.com; keydata=
 xjMEafx9bxYJKwYBBAHaRw8BAQdAtc85GIwDXLz0rh9thWXC80Lji0otVDVncXT4qaS4j1fN
 K0Nsw6ltZW50IExlIEdvZmZpYyA8Y2xlZ29mZmljQGJheWxpYnJlLmNvbT7ClgQTFgoAPhYh
 BJjMiHuM4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsDBQkJZgGABQsJCAcCBhUKCQgLAgQWAgMB
 Ah4BAheAAAoJEH6EW4KtCh6Tt+sA/jVC35rY1npFlOy7YnncTdrID8Qf855JA78IzXgvzpGp
 AP9FkuuT80m66PP3DvgYX9kVnG17mSDKO0+v2W18v6ZgCM44BGn8fW8SCisGAQQBl1UBBQEB
 B0DMwF4u//aQyzsFlO8rPJ/cqsAuPH80IeIA3HOEo5mlVgMBCAfCfgQYFgoAJhYhBJjMiHuM
 4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsMBQkJZgGAAAoJEH6EW4KtCh6TdSgBAMDS0MiWCivt
 LjzZc9bs+P/xdXywUjDKq3lpQGJ6vZ0GAP9vI6DnN7vwVK6jt6/+0aBGkog5Ura9+WwRFEdM
 vLfPDQ==
In-Reply-To: <a56609fc-09e0-4132-b1f3-f06e1089b49d@mailbox.org>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On 12/16/26 8:36 PM, Marek Vasut wrote:
> On 12/16/26 2:46 PM, Clément Le Goffic wrote:
>> On 12/16/26 1:39 PM, Marek Vasut wrote:
>>> On 12/16/26 1:30 PM, Clément Le Goffic wrote:
>>>> Add the missing erase operation to the flash environment driver and
>>>> enable env erase on all R-Car boards.
>>>> Also fix an RPC setup that made the R-Car X5H Cortex-M33 port hang with
>>>> some saved environments.
>>> Please split this into env changes, driver changes, config changes and send those separately. These patches go through separate trees. Thank you.
>>
>> I'm not sure to fully understand, which commit is/are not atomic enough?
>> Can't 1-8 be taken by Tom's tree and 9-11 by Renesas' tree ?
> Yes, 01..08 is one series, 09 is a separate patch, 10-11 are another series, and should be sent as three separate series. They shouldn't all be combined into one single series of assorted patches.

Should be ok now

Best regards,
Clément
