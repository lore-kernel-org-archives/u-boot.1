Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B3C606A680
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I28Nuyda;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLpzRhc6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8FA1340EB4;
	Thu, 17 Dec 2026 08:49:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h6TjktAxxtVV; Thu, 17 Dec 2026 08:49:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E904940F60
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497388;
	b=MhUwadV5wfpEE8ENIhhR5Vfz/dhCvczdvonGv7p9g+Sue6K46DCDCC/vx/OYCxPBC+85
	 /Lm5wjit+nXJXi5EQ3kXRRrL+VXIyV8y92sWXqGvkJ1NADqRhsOY6kBQ0U+xKax0zKqDb
	 DcGp76JxDHqTbrmWYoRqw+FbrZpwRHmLsfjAfoq1hB59zFV0Wy06UVUCZEUqUCNZpnB+S
	 i6btlQDTqG8OOFRW/A8RQFLYUgUchyfTKQu6R3zFNWWDCXpQ4UZSV0zkbZ+PrIY2wteEo
	 idzdLMiSYxdqvAX9nOuQxfknsEoYGvZ+I1sonzS4Hrib3Ga6dvrKmcSaNJIZK1iRx4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497388;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=X3bocLe7GZPLpPqn/29Y4qlHJm7L087P44uaGA/OFp4=;
	b=A3tex13/fRaI6Fl6NLkue8YA5XUXNGrk8XrCN+rQjv+UunvlewXty+uLAJLEOX+4zwXv
	 M40fAXx1sXBqfpDDj/jkg17HDOG6BVqOh9aKqQ94DsmpBvOBBgNo/p3wFl9QzkrcyPlNk
	 jUiQcUQJF9j8WpTKgM8WAfZxbYHAW1+ZUuB3eZYaT1f9XiAVoo8w2b6w2MNcGDQeXzK5D
	 49IvK2U5/LGIK5Cb8XGh6awHldEQr8ybMUZtSM7davrq3b34NTH6BLirtTGh+ucszqugs
	 J8lQWqw6MsEJtbfflNlQVS3YnFhYqyNypoSO9/10MGJJmBsfxlPFoTR1lAuZTcfzHwQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLpzRhc6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497388;
	bh=X3bocLe7GZPLpPqn/29Y4qlHJm7L087P44uaGA/OFp4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I28NuydadmK73/oiEcENNMPgMg4PIzwjqov1F8JN9xCtPEJlnSz+w0GGPHzwZTOHc
	 9eqAfPEIm1nKFfXWRhZkL5YG7b728AfTZdBF9NlqNEZzAZF/7kxWwY5bAvfzqDA7ZE
	 qV2ptsqOHVam5l7Zh2iXaCPh8bLRbZ9lu6fzr0XhTYvM1EZNP5c7nQH2VM4FUvlFuw
	 biGSA0jlNAys6t3mrY4aDv8a0dbi4oDa7xLx8oCmK/ydqcl92e9pNqGsueRAE6oUzC
	 +enAd3LJV9S3hQEX1Km/lD0ONTHNvGqizo+NgiTiwzD1HOebqmW6SvJmW427uZ6Lh3
	 1nP+OEnQlHB6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E904940F60;
	Thu, 17 Dec 2026 08:49:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B265725C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A3DD640F78
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PxhSZKiIv_dm for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:49:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0692A40EB4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bLpzRhc6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0692A40EB4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E172D62184;
 Thu, 17 Dec 2026 08:49:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE931F00936;
 Thu, 17 Dec 2026 08:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497382;
 bh=X3bocLe7GZPLpPqn/29Y4qlHJm7L087P44uaGA/OFp4=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=bLpzRhc6aD4Ac2M6wX0WQCsL0D5znTszgarw+Vaaxp/W8X44BTcZInDb3o11d37F6
 tKL/z8JzGXhbk62aRp+FVeLVXAkfBikmgt4MdC3CuJsG3Na/cKiyzylafd9ZeWMkNt
 /l5pYNm7jsPidbCe28t+oX0Utzdy9P/c0I6EeXX7fC874pwNmZskdTAV8j+EG8c9BZ
 GUE51Nsdlp+s4bGpyUbfxC249BrDoW1BGZjt9OWT13dY3o3WBjV5HpOxc+VmLlc0pj
 Q1wISYNCn0da8pzRR3LiTNvdR6wZCLJsP8H6blgX6K9QVgRqVbzSMViVmPdId/skU0
 DG4oELQRVCifQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 6/9] iommu: qcom-hyp-smmu: Add SM8350 compatible
From: Sumit Garg <sumit.garg@kernel.org>
To: Demeter Barna <me@fromdisposition.org>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, 
 Erikas Bitovtas <xerikasxx@gmail.com>, Johan Jonker <jbx6244@gmail.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>
In-Reply-To: <20261114-sm8350-support-v1-6-414271f59474@fromdisposition.org>
References: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
 <20261114-sm8350-support-v1-6-414271f59474@fromdisposition.org>
Date: Thu, 17 Dec 2026 14:19:00 +0530
Message-Id: <179749734086.26825.11908158731690568966.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=331;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=2EJ4EBElpmDrkGuVF9ysYJjKfJRL1HfwXjUEHVYCEkA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVFzHJXJrWf7hZ+eCurMZ1ApUFHHWC8tNZmPKumKtzB
 LRUBpp3lLIwiHExyIopsqR+/TZtm9C/2lCrEzwwc1iZQIYwcHEKwERcDjEyXHrmdvsf74fYygtH
 OHpmny/++OuW9CHFqpO2Wws7b0zwWsXIcM/+sPiarIn8aXPzHWUrL/qEnXsSaHc2NfBaW9i1764
 6nAA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> sm8350.dtsi describes the apps SMMU as "qcom,sm8350-smmu-500",
> "arm,mmu-500", which nothing matches, so every device with iommus fails
> to probe.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
