Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932BA606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 17:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iRubARVX;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oeSqCsOi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6EF3C40CC4;
	Fri, 18 Dec 2026 17:09:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H_0OCayJcIpY; Fri, 18 Dec 2026 17:09:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AA31B40FBE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797613772;
	b=j1hEXGxl6AfQatSjvfcfh0Ps3fiRAYn2GwwPAoJn93Bxqjj9801XTe0+8oPdD/ziIf/F
	 PeriLavMqvZiVguTlxfLJTUkJlg0FXyxipv/xc9HjLyhZR/auWINeQUWjYPKi2ZTb3zUa
	 hvTrowx94jh4Y3WnAxPY3m7EtiZzGTEYGL1pbevzg5Wueh/m4kj/cz/+LNIMLATSMPGyO
	 JXGg1+cIGTfEXPBkO0JsWA+eZRy1HlwW/yxQGGtPuw7m2vvJbAFqCoHNofa3OYDPtgPIg
	 Kb95Zci0hQ3ql0se7Bn696hcwG/aDtAt3jBC402tCfEvPd9IiJaJ8CE0/XErYvD5gYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Zn92gnK+6a67Ny+61MpZnoAw1t0pK2zNgy1hb1AHhQ0=;
	b=i6BEQRJEQtAdtpDBVyJYIijQGUa7cnij466Viti3D8Kbwt/PGsnlipxNmIa4vELyeeyC
	 KSgCZRqvI/3pNShuq7gGO8ehqk5cHHf5lC4Eh0yH6xcvnBbxoQOLwZqk1EvIJztNdYGA3
	 P5bMCqlacMJbI8xvbPI8MU/2dn7rPV1u82NkCjq27TAzvVTUJNTarV6jMt3LQMHiA4E1Y
	 MxbOfap902QsEOmJ6wt6l28kI6ATF66JWw6iNM2e27nXSBarfzMsRY1TOwmCH/8pU2GEj
	 Mbe2xBahqRAGGBCzE98PTELPAPt9ET4EgUz4JRO6K0rOqxZpvYjU5g+6ijfMlFkkFdw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797613772;
	bh=Zn92gnK+6a67Ny+61MpZnoAw1t0pK2zNgy1hb1AHhQ0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iRubARVXD0DBbY/XrtRdPpM/kcyGymGmNUVLQxJjg5Ps6FngsOs2YgBDtLkuHmWjP
	 pIo4OQYnAzFSppcShDQlPaQNJaZUe2ChTouIY1PWBeeBF35iNsRtTxpNzx2+0OLSs+
	 G2OX8nXR9415LV9nPvWbFtYCejs7vWlNLD/ss3vBkLvi93gxiY937dBnc7zOZ7FvxS
	 uaT+mCSLvrhC4RSwIB+7dK+exJnDHI67JyCKGSYPKCODJmZ7Wohtso5OfdlWmyZ1uh
	 mxJHNgwHNikmyalhis/2vhY7VC4I97PgUUzy0jGVOq+7RYfhVxq4JgOBQ7Tfl2vE8t
	 mExfbDGFWKaRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA31B40FBE;
	Fri, 18 Dec 2026 17:09:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C89C4169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:09:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B8E5082325
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:09:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LNvpngChCsop for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 17:09:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 97F86822C9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=oeSqCsOi
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 97F86822C9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:09:30 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso16659045e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797613768; x=1798218568;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zn92gnK+6a67Ny+61MpZnoAw1t0pK2zNgy1hb1AHhQ0=;
 b=oeSqCsOiIdyVqZJS6+1NZzFmcpgf0M8ajPKOSX6t4KVas3s3faVcVRxLIg7P826fcC
 zpUm63gPFyPR3oBFfFt5nBJFbutSkx6LEECnewE2UTsrb6T6/3b2olBw+fzgRDkEeiPR
 cDFZOUy9aifDqjoFpfRCBAQhWZ7BX5aJO/XFCzoaKGt8GF12SW1d9jrHzHGgZVPZthzK
 W6/Sdtr33hU68dua2scGGMLf2us0h3AfEIRtxjjtCVGOCYUc+XQ8WXMQ63dWsgiSgLgg
 O+m7UaFfqVSbi8lu/aITxt7Bw42FWr+tLaxLTEN7ur6Fb1GQ+f1HD5eUp0IfUNRpHI5V
 WuuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797613768; x=1798218568;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Zn92gnK+6a67Ny+61MpZnoAw1t0pK2zNgy1hb1AHhQ0=;
 b=cFqsY2T+IPEC5OgOyAx12+crjkcIZqEVMjBQwJBJBgYnmENhL1JwM3YfwfISbN49t6
 61RotUj+7D9VCvLsTBgbreQB6Mjv7N3rLqYZW+QS6S9dnDakjbnETK5kqnwq6g/zxvAt
 wKq+5BtlnVLjbVTaD6XPBfN4fBOz0A4wtOA/E5ECSXhrqCGnH4jiteu/oYdzgYt3zsym
 p622ZCWJECvlTl4TCztsjMqHoDiOpqeAJIpFqVkik+EEMkzn7ATGwGWdu3AWOuJXlcnQ
 y1us0CxrljSF1Bh8gKLp/DKmMDSw0DFdIYAlKxEetNXpvZUtO0VIQhK84t+pwJY2hWQA
 b+zw==
X-Forwarded-Encrypted: i=1;
 AL+hErEE0i/O2z0lwlWnGlJDZ2ieE6Pw+plLWKbIRBgX9h9dq+Bin8+MxLynBUJxR1hRh1F7wF0NYD0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFN8tbMoNlsUHmsPKjP1L4+/WHBeZRWJDu7QOelymWxZWYcVwkI
 AKNUUR4W26fhZ4KfDNZHutbwX2RedYT2cWERfYAK3jsplp23eDrbILVFh3GArz5oxxk=
X-Gm-Gg: AZFdTZdSVEz/RwsRe7W6femDlc6X2h+IpFq8Wa+1uJm1cDGVUFQXsqCnIui56rkkbp/
 zwG2y7KsW4cn9dyVXh+NV/KJMFk4TDajz/zRNjlgDCcvYz+IwYwp2LZO+aVQlNNcNWVTdlLBp/I
 8yWhTtYzuFJt+4aHRQ90T2iv/pIejEjt9YtdQlt0JiieQdYpWTQnSf8dEktE92xGEYiWOGd+BrZ
 khqCOcIpZir5WLoeesKWvhzbwAxhHa/F+Ptd+BqHe5ic/j8Zwu8TAH27wbK2/oUuP3yuCM75cUz
 jphFggaqtjSh7UPihFrSuwb6cgSdgHKHmqrmnzQV2aSKMoFtLk9Xla7a6iL8DpajOI5R8EcuWVE
 wNkf6DqBSKwfRbKyNtx/eVI5TFbCMaOBJ1/+Avu6mxevtKltnJDH9THU9uMYW5Qv8+BV66UoMkM
 8B62w4LevHFBd/iaxCMUzUS49uYkjf+5hp0oMXWCxXpRAfIUYyGDH5tupQ1M5Tvr6mc9FV9gQ4o
 JrBmQbxAZFAmeJVjxRjdqSWktzh7jWlnEhJ8sI8ch1aAy/KGLBtSGqPvVd4buchPqJUAF2PnN39
 nx04T6wYpjXRJA/+23T7F+xvIy6lMN3MqeMb6FXkQPPZPwfxe0FMpUSkuGFYGoqCRiubzC0=
X-Received: by 2002:a05:600c:19cb:b0:4bc:39f8:eae4 with SMTP id
 5b1f17b1804b1-4bd9e126f56mr119755575e9.30.1797613768193; 
 Fri, 18 Dec 2026 09:09:28 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm7786095e9.13.2026.12.18.09.09.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:09:27 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 u-boot@lists.u-boot-project.org, Naveen Mamindlapalli <naveenm@marvell.com>, 
 Subbaraya Sundeep <sbhatta@marvell.com>, 
 Pranav Sanwal <pranav.sanwal@amd.com>, 
 George McCollister <george.mccollister@konsulko.com>, 
 Bharat Bhushan <bbhushan2@marvell.com>, 
 Suneel Garapati <sgarapati@marvell.com>, 
 George Cherian <gcherian@marvell.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul.cercueil@bootlin.com>, thomas.richard@bootlin.com, 
 gregory.clement@bootlin.com
In-Reply-To: <20261218155351.867337-1-maxime.chevallier@bootlin.com>
References: <20261218155351.867337-1-maxime.chevallier@bootlin.com>
Subject: Re: [PATCH] pci: keep following the ARI chain behind single-child
 bridges
Message-Id: <179761376742.906356.9642565626727710345.b4-ty@b4>
Date: Fri, 18 Dec 2026 18:09:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, 18 Dec 2026 16:53:51 +0100, Maxime Chevallier wrote:
> ARI (Alternative Routing-ID Interpretation) lets a PCIe device have up
> to 256 functions instead of 8, by using the 5 bits of the device number
> as extra function bits.
> 
> Commit fbde868ba4aa ("pci: skip unnecessary PCIe scanning") made the
> scan skip every device number above 0 behind a bridge that can only
> have one child. With ARI, functions 8 and above of that single child
> have a non-zero device number, so they are no longer found.
> 
> [...]

Thanks, Applied to https://source.denx.de/u-boot/custodians/u-boot-ufs (u-boot-pci-next)

[1/1] pci: keep following the ARI chain behind single-child bridges
      https://source.denx.de/u-boot/custodians/u-boot-ufs/-/commit/4cfa0007cbbb49197a54186fa4efb90f7d7dca57

-- 
Neil

