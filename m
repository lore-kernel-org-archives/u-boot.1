Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A85606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 18:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FIKWdZZ9;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GBCT3lPo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 867E2865F0;
	Thu,  3 Dec 2026 18:05:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3RPZkrYEOc_M; Thu,  3 Dec 2026 18:05:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C67FD8661E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796321147;
	b=ehRsLputmSqDNAa/bmaznZ7PfNWnfQlD+gXbs7IiEzhqywQ5hQYIhLEvRpO68SRJwR9z
	 NkOITm9qvYtLcBcWP+aGCRQt8JHd5Ckv/9y0VKy4xrurRs5gXbel7ITiFLtohDWGPvj1f
	 M8EzMv0Ua4jbXd2YoT28SCHdWkdwYL29whfI/BH5nFXgH8Os2yhgeDMsF0W1e7nHBYhYl
	 X1OmpbyWu8TSFgS5d/rv558hUO2LBWTkIoPCs31AdeQhG6MhpsevofTNEG1DvZhoYCRm1
	 0pZ75BF5RTT4Ob3LrSDSEEsMDaEP+RhUpoRHKm5tJ8IFcw3cSyc+MlsIzsNApi4zL3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796321147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gMktDWPklF37/khlgUuCiMH/4surWh7SiyJt2WYBEJg=;
	b=rmUJvt5hgLJaUw+b92mBBVusK846Fc5SJmc66x/HSgLeuAdl/48UdhmJ9NOOTtXTr91i
	 MqGczygoLLbatKIRtsVSS0lOwvZ3ADtUh0bQ+uLB3gGHc1TZ0RcMVLw6jujmQ1xid+/kL
	 0lr6/HI+7uccEk7n5VG4in4jH7vRxiOPvbYkQsRrTya/S84SG5cci+MzAbjuuv3Y77rnB
	 FPIvi6ngDsD1DbAi1dZXGti1cbm8g27qADkSfDzdk+6z6PoH+OkmOK90y1ZJfhzaH4w+V
	 ge3LnNUiA7atsCHco/AleSl3upw/Its8sp17/8qhmCSWMzuc/WtaeTYY9AOsn4svbyg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796321147;
	bh=gMktDWPklF37/khlgUuCiMH/4surWh7SiyJt2WYBEJg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FIKWdZZ9e04pSNYg6ntMIVBHV5Jbb9QM0oHGokfttt+Sgf9GnNmyGNcCwjtByeRD4
	 47YdScCkmjMVaVv04QW3634Fe1YPYB7DljT9Qh5uYY5zxyNTVLNTjfLSQm/L7r16p2
	 N03sfmK0xeRE1dLDv/Ll2ZAX9zvu/Xd7FH50ElRuKRQ14QBqeipMwgbTU6E2tlyaPY
	 At7bX/bAwmkOoFaoE0QHyhyW4bbOmorYhAWVdAI2NM7LuGXV9DfyPrKarDdoYbiqTC
	 2r+5ftpz6z8Bos+ZWM3cCGjQ+gJNikwrLgvEm7rG6I0MgQ8WG8G4zpqdLW4a3cI1xq
	 cEjV3DVcs/10Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C67FD8661E;
	Thu,  3 Dec 2026 18:05:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C9E43DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0E10D61623
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kc-5Q0ZvCL1m for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 18:05:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 315E060679
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=GBCT3lPo
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 315E060679
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:41 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so111664f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 10:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796321140; x=1796925940;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gMktDWPklF37/khlgUuCiMH/4surWh7SiyJt2WYBEJg=;
 b=GBCT3lPoaTjY+F7HKuHfXTvm3XsSEtJbboDz/kTARUtN5Dc3bB5nT6/ZlRNBSJxp1+
 /obAeQgA7z6MQffSwv2+Cg7vTXMewp/t69fHaiqHxBWhIjRGz6tWzlMYpHGtZaY+Ww9w
 6FUovmLEFKPMvRzwSQY47Lhbyj1hIHoBMonTM2purOrijfM4Trrlp9rIOUygH7bmyO9T
 ZoIuIveuYxT12rwVKkvUzVQcAzjnVEStiwlgg9VGPhV5kxbV0k77bvHrZl55D0WMiC7b
 ofTHjs/5mV41UTC3dmWo3fypyQDl/b3zQeHsDghE94H22kv+4K0zRTxcMznhzDJTUs0L
 gITA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321140; x=1796925940;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gMktDWPklF37/khlgUuCiMH/4surWh7SiyJt2WYBEJg=;
 b=q8BhYn80l/19vmCFkrQCtDkWi4W9sucx1QSSbFdJX3ZH/ZVopcWIumAdu6pF4gYpu6
 1gQzpmVyjRBjQqHNUc0eE4/+FDMzeSxn+09yN96hmoKxKUSYjySsovTTzi1HgGVxkzw8
 7jicACBFHi9cvQPS+N8+dyIMic93/E1FJxkIrbuSkmeVBL0ucQentVEWvT31wqWlNWUa
 bvpwrSqF+UuW1m438sw2LEyAv4my7+tTyDSTy2oFv5cvNgQkvdApoT9skGYDgEVvhvqc
 DALaTPIVGe12enFxUxrDavl8OAuyVsWVZXIMbKTJsfVYOiz0UVrxXuZ2jiqvcUk64Wbs
 qlaQ==
X-Gm-Message-State: APuU4Z/c8vt7HQi0DbEXuFP5IRsRahYt5JBy0trsY6uamtpIoXUovvZ6
 WwZcGKlqx0cQSmz7Kjdcnb7kBHsQdqWhXlGtu3LcMYsjC9W71Y8MzyFmnz+cDOEK3zE=
X-Gm-Gg: AZFdTZfJxmJ6ftp7ig9NVjYPxNAJsmDjWAk6Kc8nCiNVdLmthuvL2PMagXBfALUgWAH
 93Y0qNf2/pNAZphnSdtH6gzgSMxRwYfwrhHVTVnsy/l7WZo5RK4NAlZEMz9Tj4610aSGvGgVA96
 Evtg/7jrwFFiKdWKgth+13yGj7BZbNglXLJb10crNvrXWDRwkDhTOEq+/tAGB0i446lVRV0eSIf
 pKUHQpvxm6JhCFr5S0AuVC2rEG7QF++J9Aj+j4rJu7Gy/RXyjn7YLyehFfixsb2yMVG0etkwfGF
 p03qP8xUlcNiD2ZxYqv+8wcAlkQvsVZ853GLdMcNKTnXdxlHeUZl03xmJXPW6Jn0SZoRzZkOUkm
 n8pwFKbP4FUJwPwU2eYk7rQxA7q790R8Kh1ByZEZY3KO34CYspbrZUIFZb5cz+nJYsF5ys/f8tT
 fADRKf7EQ/8HZqZWEDtx7zyRbfsURsm3cPKNMqxNGb+n4HSbu/Hd3w1ZnLNrGCOQFuVWCs8lPIH
 R0MFflHVqLzQTkGQEEMB9sTMcglcyqgycFT1ogPqu46wPIX3dpndNZnd0YmGjArXaZeM5CM0lk5
 IcoRvRWrWKHnXtMRQjwInyYRhgpb7pxtJ2iLukXOya3WohKwjJY/Y7pOsnW5P+VVKwYb+Ha6
X-Received: by 2002:a05:6000:2c05:b0:48e:870:7791 with SMTP id
 ffacd0b85a97d-4abb18cbe21mr85202121f8f.26.1796321139813; 
 Thu, 03 Dec 2026 10:05:39 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0b0esm638098f8f.6.2026.12.03.10.05.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:05:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/5] ram: spacemit: Add DDR driver for K3 SoC
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Udit Kumar <u-kumar1@ti.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261203-k3-ddr-v2-1-44ee34164537@pigmoral.tech>
References: <20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech>
 <20261203-k3-ddr-v2-1-44ee34164537@pigmoral.tech>
Date: Thu, 03 Dec 2026 19:05:33 +0100
Message-Id: <179632113396.1655575.11809922133945884106.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796321137; l=731;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=4FxtRs3whzouMf4GgY8o/eF22XD7GGslfvBq3jF9lBo=;
 b=ljwJlsZNGm7k6GnBBGKfZEJacY0ywMhY+OvD5p0uBPAuWMHoD1rQlECxmXrkTe5WJfuMSmxww
 /EK6QCKsRMRAhw1SP12awjJ9PXdBQ9DGT9XNONNVec6kDbqNK7G+WvJ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 14:26:30 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
> The SpacemiT K3 SoC integrates two DDR controllers, each paired with a
> Synopsys DDR PHY, supporting LPDDR4X and LPDDR5 memory. Add an SPL RAM
> driver with initial LPDDR5 support, following the vendor initialization
> sequence and register tables.
> 
> Select the memory profile using the part number read from the board's
> EEPROM and supplied by the board code through platform data. Fall back
> to MT62F1G32D2DS when the part number is missing or unsupported, providing
> 4 GiB per channel and 8 GiB in total.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
