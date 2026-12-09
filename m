Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450D4606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ft2QpHYu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1fJyW65
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D32E1810FC;
	Wed,  9 Dec 2026 16:18:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8b4j8J7SueFJ; Wed,  9 Dec 2026 16:18:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E4FDA80F4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833097;
	b=DDf3b8pU3wHs1L1PN9Q75eHz1w4ZoOTJ/pOALipSF07NLSyQEmRuiQHGCLzbGuJP9R/E
	 wZXHCPP53TZaz15z+9Gf1fAbY6hbJhdR1mWCB5UbvQfpQgPLNkPFfAJAtz66/yCPoA2xD
	 fUrkUZb7vusDGyp5FPKkGP29MKNgWErd9428KBvLW3ZD0LBZT9x2YlDO8uTWCURbB1K8X
	 0EJKtvajR+IeiMKbsnKdyhRuIO3ZdALASR0JBb2Amhh8/QbScoSr+5RzT+E+JUhUN8bRn
	 jfAa9XOSD/Jx8/xOqCLcseOe2LVsEbJM4XHMqVkhIGncgD+Wwm4iNnRYCcHWpJEzXVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833097;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Hb9rjOm+Kg49hgyhIG5f1UdK3xDwKRW2bd7EzorVJVU=;
	b=PJXlTsHFogi81haPae0bsb0HDqnbR9lUSJrKTI1C2Yls80ta2mpVv44Q9xQXVMNGeupZ
	 N0rDDXVOrRdfTeHbS5mrmmzg8An74BVbYqhVona3nY8GyW3qMKmEWJTWDE3zC44CSMIor
	 SshqPxIgB2hYe+vzGGDfQNLmotpsBPF4PmM92LRX0jAmb8ZWW/vNgRtq7AaNRPjjuieHu
	 XR1KOjTTsqyYuRLYI61oEo+Aq76YFhzfCMTolqk0Ehj+sl4f1z7M5F7iJK9tWCQI8WVwy
	 JzAja/kBqQkFhJo4vrKT8DL71oqXnpMtOYjcd1RwlBMG7QLUg41eJkGJsnWSooaeACg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833097;
	bh=Hb9rjOm+Kg49hgyhIG5f1UdK3xDwKRW2bd7EzorVJVU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ft2QpHYuPeICqJhT78ZGJgQPsu8UtGf3GCTHfo97cYM4fNWbGNUEO+ePU7693L8Ap
	 62ka5qdYV+0Wy/bEJT91jhtLe8hHcqQWNj87GxV5HVpsDxMIvOUDFugD0vGS7LT6OH
	 sO0KwVgzfbLohKxebdBp2iRVyxn9dZj9GRikjEaYXkuHYzEFTV7nRA7hj08h8NFvbU
	 xvYYMtb/z1AxPpQwla/v6AsXlmIpNhZUduflCl/fYvQ+jq7ssgQtAgpkW2jfYtc8Mm
	 3nPTfJKhR/BA9WPXqToVyjAV7a285sV8Nbvzls7jM2DWtag+LHkWb7g20inPSVcACh
	 TkwbPfQtsOjKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E4FDA80F4D;
	Wed,  9 Dec 2026 16:18:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D2BC69E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:18:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B83E860A50
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:18:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GEVPIkIEvUA7 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:18:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CCFA060684
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=g1fJyW65
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CCFA060684
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:18:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D7EF140501;
 Wed,  9 Dec 2026 16:18:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AD341F0092B;
 Wed,  9 Dec 2026 16:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796833092;
 bh=Hb9rjOm+Kg49hgyhIG5f1UdK3xDwKRW2bd7EzorVJVU=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=g1fJyW65KNTOT6l9UDGzKKZa2tqli7baQEXcfflAaF3dPqVrgAmZNrddnn5xDEeFy
 yzbD+6lM58oEKmtVI+2BRDnWVdxWC/wdCn8JNKbA5wqonWvI6FfAtTtXkZx67pJPFQ
 eXIc504Q+uNmkogB2WQ9ub3h9fAZcRIUOX+w+Xfq4k54n/3q6EU1I6c4dgbIWybiV4
 aHhRLrCR3G4nuEQZoDBdayPg5MbW848NNSgMKwyycONYekSroE2XxUwgd+Uhhf0SpO
 Q69AnYJQts2AbAfE9ynf6Wlb+F1BAgBbyOETJrwPIzKrDzfvSddhLRmi1OahvPccgQ
 zsFVI+R8ULlzg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/6] fastboot: block: Add GPT/MBR and device selection
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>, 
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Julien Masson <jmasson@baylibre.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>, 
 Francois Berder <fberder@outlook.fr>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>
In-Reply-To: <20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com>
References: <20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 17:18:07 +0100
Message-Id: <179683308711.91736.8089634728213753502.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1389;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=+9tVexqR/aGFK5/h75RqYApd/ZvPFMkcjAACgv5xfvc=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrGX8/sOWSEYj1slNxIhwEWdhVii0KmPjOGq7Os
 o1rOKGp0HyJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCaxl/PwAKCRAZDR20Zk4Z
 NeQdB/49Cauggpih9o7kKI3zvUDMOiA6dfwMxfY7lfV3hMk/q3PCf4trvPGk1uD+qDgLvS2Lehb
 Kg7g+hgUrclZwrUwRYfGGhAIPd40Ud7VEu57a5nl39eM868NhkuhuKxGRB9oUCvGVDEBeFtKbK5
 cDi9nARgJamxPnl31VuNOSoPMEsz4Yoz6LM9Mpshi8oc2RjRMlUug6n5vgcsiTW7X00/LU3+XeW
 5QmWpdZg6zwRseQFREotl6UGLtDt7W4fNbmbCVnKxqEwa0V/NUMGlGKVd3JjxjfXOpP8as5DJV0
 9cwO62j4jXSqmfM6XOzT26lKEY5vQ518i01iSQzVlEs7FM95
X-Developer-Key: i=mkorpershoek@kernel.org; a=openpgp;
 fpr=8234A35B45C0D26B31C1A2DA570338B018144F28
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

Thank you for the series.

On 2026-11-15 16:35 +0530, Balaji Selvanathan wrote:
> This series adds GPT and MBR partition table flashing to the fastboot
> block backend and lets the host select which device on the configured
> interface to use. For example, with FASTBOOT_FLASH_BLOCK:
> 
>   fastboot flash gpt gpt.img        # GPT on the default device
>   fastboot flash 1#gpt gpt.img      # GPT on device 1
>   fastboot flash 1#mbr mbr.img      # MBR on device 1
>   fastboot flash 1#boot boot.img    # partition "boot" on device 1
>   fastboot erase 1:3                # partition 3 on device 1
> 
> A name without a device prefix, such as "fastboot flash boot boot.img",
> works as before with CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

I'm interested into picking this up.
This series has received a couple of relevant suggestions from David and
I see that they did not got any reply.

I expect you to respond to his emails (either ACKnowledging the problem
or discussing his remarks if you disagree)

See:
https://www.kernel.org/doc/html/latest/process/submitting-patches.html#respond-to-review-comments

(Which is linked from
https://docs.u-boot-project.org/en/latest/develop/process.html)

Thanks,
Mattijs

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
