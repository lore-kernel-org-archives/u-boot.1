Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EE1606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v9qXFzjf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5H6jltu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7481821B5;
	Wed, 16 Dec 2026 14:05:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CQse3hggrWsp; Wed, 16 Dec 2026 14:05:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F1D5F8220A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429919;
	b=HYe9KGUWHWjr4jUeMa5iG2rcukXZln+t3eyEh7w5Nzw2yenLpL/GUUlgYrMcYTGs/eQB
	 U1hehTgX+bdk0E4iLM+rMLDNZrvRceXO3UKBLVZkdYB8Hf8ndDegZ8t2Xzsg0KuJ/0ie0
	 7d/uz7qytlPR47/BnKddZKB1mTMlvvqAPIHFSD1ml7XfQD9k0nEwN+Nuo9uE8t3z1wh3e
	 5J1sz+h2Lbe8ZgGRWgFnoPsVitKM/Nd7CjSk0gzmBBT5iG5OWnBW1QtNnutq+IoEdyKOi
	 qeIDOKQ6+Ard9kAurwEBYGzEn0+xMbgiiio1DEbIgbrSZEdl3SLDF+VrefM753zPWaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dgMsz815A8Di+O2zsiG7MH+qKkIiCnvwphB+AS0MlZ4=;
	b=R/LxyDjKjipowak9HuFGznEOqX5B/Ip/KyITyBQVPiD7KcdDZb/tPzsX8KyBlKYxDT5B
	 88v6WBmB8C8ho+MaHzRzJYfeWn5zNFSOTjOmXTVsWCh3kM9dY2Dhzt2feeMTVZUlsmE/t
	 QXfB1XBYQ014Usu+KqkA1faXifsDYDzwbneDdXmOyDO6M5H+/3iMFaQm/2NDBAkLCAoI3
	 KX5bYfTFBLYEdiHNxuchR2xD87lfUHoIbCkNtz4W8M3n+kjALzxwsDlyPsMbJ7nW8semD
	 fx2O+gqjnlCLDL8u+MqyiH/vIJC1/OHjXuhCbTWR7Mq9sbUd11Om30+dr8+OYisxEnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429919;
	bh=dgMsz815A8Di+O2zsiG7MH+qKkIiCnvwphB+AS0MlZ4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v9qXFzjfQ+ylzPQbAHjNyb2Ex4JEyjA2OISBN84Sb8Bn/FH4tD/ndw8t/qNMUYSBo
	 zCyovL8gsmBJsaWUcjDeNEIZlRAr0bJUsMMss9YQfK9PbWBBXIvowmvfmE0O2GC08m
	 UqpDEc4XlfCOSuC7vWf8IuKQ75q+gOn4+/L7l8TfDQwlJqKsHlLyEabJKLTONmdnLn
	 9l3OSB+yQgYje9UpMud8fgJLBDdhOKnA6Smoy690wZv1SV/9T1uaAnepBav59cvJUU
	 jc5+DKRoUbwiC6GH/G2H41tbofeEAjtqm2pDnhdf57TpY03ugDcNQtw499jb0ubKpB
	 AEVoigP1UUF1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F1D5F8220A;
	Wed, 16 Dec 2026 14:05:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 74459111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5A3F460858
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mp_FeUrcJInM for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:05:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BAADE60809
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=h5H6jltu
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BAADE60809
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0FD024097E;
 Wed, 16 Dec 2026 14:05:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CFE51F00936;
 Wed, 16 Dec 2026 14:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429915;
 bh=dgMsz815A8Di+O2zsiG7MH+qKkIiCnvwphB+AS0MlZ4=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=h5H6jltuqvYmctF794mf2o0Rt/2kQxe5F9E5Rsdg6tlcYG4Svnq+yW32/wwC15xAV
 gLvyqz2TSbIZVJ8EZwiQyXkSh+BA4jBvaPJ+YzP8AImY7+fubzWIfuKB5e8X9atJS7
 aJt8wmw7rD8KEdlW0JHTDD/p84dijnpdxUL1lmpJNnxokpT2LULFJYJ+ECOQHsevi4
 pOf2AEeKVGXR7WwlY2bzqrFWk1HgqXvFDjMIk+UK60NtyUmrHfz7AuBiVoh1M2xsBO
 dlkIE+06aGynB62zABLcThcX2Ovh3K3ReRKLKCshT+xcgE1NSFMN5OmAiHjwZysQmK
 mDw3ejn2Xgc9A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 5/9] qcom: smem: ignore partition entries with
 unsupported host IDs
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, lukma@nabladev.com, 
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com, 
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de, nikroks@mainlining.org, 
 jbx6244@gmail.com, u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261207120226.3658324-6-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
 <20261207120226.3658324-6-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:34:35 +0530
Message-Id: <179742987545.2855751.17277069981251566593.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=885;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=d+KZunGCOvtaaofI10B+KM1D45CGkolyc+H25lN+5AQ=;
 b=kA0DAAoW1BqjeU3rPJwByyZiAGsimoChStc4mlrLlG5YPV+LFkbj1Zx4Lsy5RaOf7mKu6e5aZ
 oh1BAAWCgAdFiEEZfX2lrYS/n1VOsgM1BqjeU3rPJwFAmsimoAACgkQ1BqjeU3rPJyfxQD8C8ZN
 OnWE4/E2MDEwesWKiqDEYA1b8//YdWjsVQDxYM8A/1eTXXHgIFE3AddL/FwOBGcsGR3h4Ll/4K9
 DZc4t3iQL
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Shikra and other newer Qualcomm SoCs report remote processor/host
> IDs in SMEM's partition table that exceed SMEM_HOST_COUNT. The
> current code treats such entries as an error and aborts partition
> enumeration, preventing SMEM initialization from completing.
> 
> U-Boot does not use these remote partitions, as all current SMEM
> consumers access items through QCOM_SMEM_HOST_ANY, which resolves to
> the global partition. Supporting the larger host IDs by increasing
> SMEM_HOST_COUNT would unnecessarily increase the size of the
> statically allocated partitions[] array.
> 
> Skip partition entries with unsupported host IDs and continue
> enumeration of the remaining entries.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
