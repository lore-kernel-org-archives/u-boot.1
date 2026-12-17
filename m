Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1B6606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d/nrlbhw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hihz67Mf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96A9B81E60;
	Thu, 17 Dec 2026 07:36:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5c8jPShUIvx6; Thu, 17 Dec 2026 07:36:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ED35F8129D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797492978;
	b=etgMGAYPDoP+RHZRQxi5raSbTVgR+uvy/bSCS+nfj34aTY0BJ0Dv3YFnWywiFNFFIV8A
	 cVRcj1fQuA6zrLUnwWxnJ2UWEwcVeCkYWqYjjf9KJ8Uc+6pXBBepzR6hrPOLOGuTPCtZ2
	 Po7GcEUNNo1xn8C9TuhumPCPcLaXNJMZOQTO5yLL7wfJk7tWoulb+LscRzgaqstl8xVcJ
	 Rs1c7CUucOTwdk6pt0IHcuUzrRTOsWjbMU2X0nza1hDD4wiliu3Q5u6OcqJer8nSnp5Er
	 i5XlxjXj9cu7O2Uf+9UvBlWCYN3TWe2YDnJIi730NGMgT9+dsmwwHE1m33KMw14VUgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797492978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/1CyWwXqH4ueJGViSTYaAWZ9qmyWwYWnT8GZl7tYda8=;
	b=lOIXr+aYVeDAXuOMEc3saofanj37/OuhxN4UhtDH12VWelNswGF6A9+VbU9Ztukfcrxr
	 Xg4B/oCBl/iWw790dEWZw49mMhs1ZKlNpRnQ1aDCaXRvMhZ4+tr7zJztGzre8++t10LqR
	 TV5RUy3mZuhnrbIm9oyVALBGzX76cv2uGJutwdaQjRV4Zp6nLDst4Sdg88WLXFDIaKL3A
	 ed1Az7cF5Y4HeqqGb0nogdo5XcLfhfj89ZPxu8/lMFer6XH6z8ePHVO+KDpNe6eziws8q
	 eUHZD/jY6jaV5A3UtQXsonBgx6210Dx3sva3RbyIVqV/zO1PKN/5K1sBRS8eqfsfdsQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797492978;
	bh=/1CyWwXqH4ueJGViSTYaAWZ9qmyWwYWnT8GZl7tYda8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d/nrlbhwxMpg/NxEU2fj0Ge1EXOW6dsCAaZc9S/r3Y8ujh16WX7sZmmQSWC85HXIh
	 RvNcq9gtNjzkynBqcQYJ5AbZoJVqEh1eyluoQUSiO+ZmN7BbazoRJntvjhROaZOdWi
	 v+G/5GeGDe1eRcGvOv1FYaEv1XL1NCcqIHKtZB8i7Y3GeTamm9hsMCipGUvKejgpuS
	 QxoG0FaXReeP76fBG6SpqaTSjKyif8zOOCWhI1DOXCKEr8G8OFSTDL5F/fjinPqr5M
	 t2rI5aoXljcfqypTeZd9mu8mrOLtPedWC/wJHYVtnUaKb5B8jKNr7TV0PGBERH6Eyd
	 4srPVGp6TIEvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED35F8129D;
	Thu, 17 Dec 2026 07:36:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AE6CA105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:36:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A02E460B49
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:36:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fdZDmT5y6nLc for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:36:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0108F60B42
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Hihz67Mf
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0108F60B42
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:36:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 51DA0612C3;
 Thu, 17 Dec 2026 07:36:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC3EE1F00936;
 Thu, 17 Dec 2026 07:36:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797492973;
 bh=/1CyWwXqH4ueJGViSTYaAWZ9qmyWwYWnT8GZl7tYda8=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Hihz67MfAE9ovDFNEywCKo/Qp4cGSpVDsgl7qUz1dBfet5vCnMKywXPBCWjurLDge
 S+DSLtW8yj5YLK2iNj1XXmNYumFAjV2s+pPCwU8AEqM8w1/iAtKbxd4A1FHXaRWX+l
 24w6wR59PIq5KPN2yusoKbch2tLn7rH9OW4FpdPrPSVER+jISVexGUuBPY1+WEgPOi
 B3vRLBc2NxdhKiCBIGft+qL8c/zjVYgiWb4kWbadmYqn4Et7QqnG377He9THk+cyEN
 etjpJHgXiAy1yEQL2WGhTAZbXQGRJHUH3XMex5dsH49Ps/dvaBCMxrserZSPX0qqYO
 Fe73dyTTNrbNw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] mach-snapdragon: skip reserved-memory regions
 outside DRAM
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 Michael.Srba@seznam.cz, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261105171752.2344459-1-aswin.murugan@oss.qualcomm.com>
References: <20261105171752.2344459-1-aswin.murugan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:06:05 +0530
Message-Id: <179749296517.26825.10417746416835590251.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=612;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=wBmrNK6ICKV8awPkorbx1dAj0nPRtyJ7Jng6hVBLx3U=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVJ7xskvvsVzXD61S7wG7mxefM96ZX1TU6FM9dUxW7P
 yPdYue9jlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjIrTxGhm9mP/5zxz2xNzvC
 sLeu4PnEOyGzblwonLxm6/WHm5YuexzE8E8/7v+x930q7/RN+/1nNr68t5/7gNWSqX7yzl9FuPS
 ucXEDAA==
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> configure_reserved_memory() updates PTE attributes for every
> reserved-memory node, but regions located in inter-bank gaps were
> never mapped by build_mem_map(). Attempting to update such regions
> causes find_pte()/split_block() to fail.
> 
> Add region_in_dram() and skip reserved-memory regions that are not
> fully contained within a populated gd->dram[] bank before modifying
> PTE attributes. This preserves unmapped DRAM gaps and avoids MMU
> setup failures.

Please list for which platforms this patch tries to solve problem for.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
