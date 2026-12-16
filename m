Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06ED606A68A
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DGGQb9Yv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5qobtS3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFA4B8221E;
	Wed, 16 Dec 2026 14:05:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EEkRMPVqVZPZ; Wed, 16 Dec 2026 14:05:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3897982243
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429930;
	b=YXPFBfTO1di1IL58lmxye8McivvmdIChGc9TqstUu9WaakP289+sGZys9UJhA3jmlhXj
	 1+iqfbYR/qmkYSvpqq0XGZzjjwqXm1zZaKVwojJBFFdxV+746HwJOEf7+LmzRaPl7Z5u9
	 f3FEOjr9UoBw9MRiz+mWXIDaP2apEyhpdef2k4QnaZQqHrHNX2keUqzFw+MlW0vsJpiAZ
	 WQDnhNpRsHCRqUA7rouPgkQ1Y7/fslEJSN55338ZSvzJ+KBRwIOZqIpWJZUHCnhg0heRH
	 r4DAhhn2mxzckrXtwXlTwbNjEqLf239D6TtklJzbgmq8we8aBp5VxxoNU3ys2lgRcmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429930;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4GWzCIxMRgKc3LaoE+NDy7bpT6WziphSMsi+3foz5cA=;
	b=EW6R8f+qQg361OC387TnGMj71YPNlmObnC/wxsoCzheqlkwP5qeFGue11uGxzgYdnqXP
	 UvGIzO/n7zxrowv7OVzYBkLvo/OTtexBrTxbh2zzy5xRHAgWndeftwp90PjNtJXp9MH0p
	 nwD8o0ia4NyXTija1BrCaYfCyriyYu/jKki7Ax2ahLfR2JX+7EwqkkCyzoiLh49VcmviL
	 jvxELSyM9XmOQvKYbZ59JVvsZqj9zxIJk2s59kBRIFH3HtCcnWI7/sUTkEMdR6kolyuzD
	 MAgvxajyWRCSIFayOe5EDTeRsyHRI7M4Pu1h/p1FBwkhHs3W1toQpqFoOOCx/OGqKmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429930;
	bh=4GWzCIxMRgKc3LaoE+NDy7bpT6WziphSMsi+3foz5cA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DGGQb9Yvc+eMNtwSjh9IctwVtz/o6zSC9aevKV8qKH3UtM68Z/tT0lkltCWpcpOlo
	 U8Cvt3ctVe1k9OjjGn1ztyxCcLWigiTYA1+GokfpLPjYzxHiIlbq0HZ5pEKKZBbg+Z
	 /0Y6qCEpiHh21v33ylVA2jG/xQ5yIGFYuAIFbo9LCJslVEYkzZv9WE8X8d9P3fWLcA
	 Nhc1VLqL1Tzz0M9XGoeTLdP6Xik6W4vi299vj1RH/wWwmMU4397gpcaz+QjnZ+FB/7
	 KSnIi+7QRK6QT3kYA5/zWvzF2ja5SE9R7d0JHmHtVEUDEKcmPi+/WtxH6Bs4ryA31c
	 UnFfxCAYHWfXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3897982243;
	Wed, 16 Dec 2026 14:05:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D292372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5E28E400CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YMnekS-ONEMN for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:05:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B79A74008E
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=U5qobtS3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B79A74008E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 80D7F626B2;
 Wed, 16 Dec 2026 14:05:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91081F00936;
 Wed, 16 Dec 2026 14:05:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429926;
 bh=4GWzCIxMRgKc3LaoE+NDy7bpT6WziphSMsi+3foz5cA=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=U5qobtS3KI4quVvaIY6hgpp9TpJsQePij9tpgv3Y5ervsuhjjEu8As8nEJqcxRSUk
 bb/2rVjc/uo+fGAX4cnWHj/pkYe2Mi31Jfxgs/MxufdiO8NjYeK66lYhhXy4oCiru5
 nrynKmMebmi7wY0b5qAUW5uKpuaus2vaoHrLWNA2b/ZARtf1mNuK8pd3uUwVbae9nu
 dBPPpGT4DEs8sNS9pQdb20Eze7sXQ4PbO4w+UbsNWpamZFIymatO6NCJxpWfpAxlLD
 nVgnjkK0Ntd7IKkzI7cDiM95YVTpJC0lwVuoD0st096JcTrNYMt4LS97oPPbgtHOL6
 Usjs4K2syi5Ow==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 7/9] qcom_defconfig: Enable Shikra clock & USB
 driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, lukma@nabladev.com, 
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com, 
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de, nikroks@mainlining.org, 
 jbx6244@gmail.com, u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261207120226.3658324-8-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
 <20261207120226.3658324-8-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:34:35 +0530
Message-Id: <179742987546.2855751.1703272368309956079.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=248;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=yvAVYIiM7l9vZIg4KRoKJXGHinKPJgzlY0I71y+4t8Y=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZjUyaCzw/X3Pr1HVqF05ouWYkJ4eW5yUVJhxcM2d6
 RcWy93sKGVhEONikBVTZEn9+m3aNqF/taFWJ3hg5rAygQ3h4hSAiZxbz8gwy/bBfakTe2cf1O6+
 YqXTrRm6481FN9kpKpb939MyFt3SYWQ4c/7+NU3bDcpOG555sN5lFOvVuRMr5tlgNnl6reOLNfx
 MAA==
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

> Enable the Shikra clock & USB driver in Qualcomm defconfig.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
