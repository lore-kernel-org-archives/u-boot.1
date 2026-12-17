Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831B5606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=G7zneJtP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8mzxs+M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1670140C0B;
	Thu, 17 Dec 2026 08:23:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pC_OsaqPQ-SE; Thu, 17 Dec 2026 08:23:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 68F9140BF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495831;
	b=U5MohllD1zjix7j27HdvSN43k3kDNqL+P6YMbfKW7+ws6e/LsGBK2lZxHg/5HQQy2/dl
	 5gTtgnhZiAcIfCVZyJDaaQaUl4O30ekU3fayEKcx25jYVI3SHbIWcgT7mCZbaauQWMU8R
	 YZK5dLhGnk0uzqdDUclYkTGmbzf4FpNmqpmIULuNFQ2I6Q7yfokmA/pEsbRjNuFx9rWCW
	 zVz/05/W6gHn0hl+rWQO3jV2q4E0KmWiTFQH1FQw+MEDGWxtGkv8Pu9oDJOarnyHzr5N7
	 pyddzFl4+dz+OACzFK42z2/kjQmFW0b1gLTgP7hwpZLeOtcBB8OM5M2Sb1wuGxOJ1lQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495831;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KpeliZ7PJ/WhQIxuWFUv4cHWnvdlpc2jW3cAgRVEE3g=;
	b=bJf4T/pIHZG7ll20dEyAoZcDKs6x8UrvrmVLMEBxzSbPKdIA/b6GAjcTK5le5ak7z9lR
	 BtzeFPpZa1WlnJVcdE3iJYHbWiHeOriGm3HvP1v53V5fyMzY3YsFwx+ou7BYEfC6TxbUF
	 ktSNHidodfW7N/u4OiA52Tuh8s2JYyFYruQeUpRPgeYpnaMlwJQF0un9tbGIkun9WdYOC
	 reoQQlXKv0rtWDUSgA3UYWc9nq0YH6Plam+C9Gu0HiIrYMiR93lDG7dY4uGx1WHQGzY2T
	 KKWTqfrLTMvo71GFzoNshjkNUZ16fqbNrlIBOEqraSgpE20ph4bQBTojDANxtDtl3Ew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495831;
	bh=KpeliZ7PJ/WhQIxuWFUv4cHWnvdlpc2jW3cAgRVEE3g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G7zneJtP09Zjn2RqNWTqDQN9iXszcZJk/LWBXl2N/nuTBrcvUjs1bmICK/lBQ20Yt
	 wGJm9n1ycmrhS6l8s36njBeBH1GU76kl3yX2aEgpAAWn8v7yj7da+LGN+n4kdsVYZb
	 i4pqdZFMXzvkI+769CQVpZn4n0c9tbrMF1yQK3TLjTnWyaX/IhTuZb2QvO1Gl08ydc
	 zN7gCptBTTZPRSXxs3cPX5kz6sPadvArUDaaqcTsfRFzZ1hvIwHG0dqpF07pzfOY++
	 LA1vTNwkNEg19FfIT3LxF6wuFvr5bi9gx1VwP/howLku0BMYXvYJVR13mEDIpQRA1v
	 luCYtwJneBYrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 68F9140BF9;
	Thu, 17 Dec 2026 08:23:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6803825C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5A05160BB2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 74nP2_qOJ-69 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:23:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AE07F60B62
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=C8mzxs+M
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AE07F60B62
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6DEA761182;
 Thu, 17 Dec 2026 08:23:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86F481F00936;
 Thu, 17 Dec 2026 08:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495826;
 bh=KpeliZ7PJ/WhQIxuWFUv4cHWnvdlpc2jW3cAgRVEE3g=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=C8mzxs+Mc/t3fAlj3xEnv4yzUq1NPcdGvUMNyrpind8c8JTpcd2deqAkQd60Ve2Ex
 hVJHrn/a681VmPxEPapG8WIX9G9EqL9PGlDrgAxTpQ2V4teqjDkhRDEb+2vZJCnRsB
 8h8IlUtk01WDMvKGE1xTnMcDRK2a9m399Kd0gTX/fOkVPOo+fFb9gVhh2busGaj/nX
 ikoXu9z3IJe0/61vfvJuc87dpI9Rxqje77qZS8M9tDRnIZN7bGSg3j2aFtvUyUizT1
 BXe8Gn2aiFF+2l/vrU61vSp7kYJ9SX09gZg6XKjo3Tw5vViNs5ELPwbq5Y0y+NHesJ
 s3WZfqNa9L8HQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/6] soc: qcom: add the GLINK protocol
From: Sumit Garg <sumit.garg@kernel.org>
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
In-Reply-To: <20261214-qcom-rpm-glink-v3-2-30ae1820a81f@oss.qualcomm.com>
References: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
 <20261214-qcom-rpm-glink-v3-2-30ae1820a81f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:53:30 +0530
Message-Id: <179749581016.26825.16057065896639477877.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=690;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=vV99D453p2XYxv3dQK+v+tmM5Qtt0WhbuFK3Mw7pAVA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV53DkB8eFyjS4rDl+oHB5maNGyde2mQ2WXGmmz6Q0D
 Xzkfn7qKGVhEONikBVTZEn9+m3aNqF/taFWJ3hg5rAygQxh4OIUgImsSWVkaFkn/MslNFedr738
 3HyNqKDLoRzvk19YZ/wXvGokrc30i5Hhpu+VKhOe5pCfe6RPLOx5KMnvYzpLo/7u4hVTGeW9riz
 kAwA=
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

> GLINK multiplexes named channels over a pair of FIFOs shared with a
> remote processor. Add the protocol on its own: the version handshake,
> opening channels and passing messages. The FIFOs and the doorbell
> belong to the transport (GLINK RPM, GLINK SMEM), which passes them in
> as pipe operations, so another transport can reuse it.
> 
> Only what the RPM needs is implemented: no intents, messages of up to
> 256 bytes, a polled receive FIFO.
> 
> Based on the Linux qcom_glink_native driver.
> 
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
