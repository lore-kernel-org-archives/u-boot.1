Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1455606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pd9p7yDG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUVENCX3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BED1640AFD;
	Tue, 15 Dec 2026 14:02:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n2YIeaA95DtH; Tue, 15 Dec 2026 14:02:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 178F840AE5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797343369;
	b=flBCficwswIQzqTJuNp/wiVQbV5p/RtqO/et8Otqykk8YgCQrsIIC5OowJgtxqm9aXeb
	 6bprFLkJNg4DFT069d/ddxH3ILYz0xun4W5v1P04RbcoNqtVOgM5veEK9NeKyLk7FsmBf
	 WeP4swdtgIIztyn9bn85q8BFzF7cnzhKN2tkpvkH9c3rKETXZ+ENly4NXkOowG2kTppi1
	 ztO+O0PSJh1moi1lsY+DmVcHqipw5LzoHZjXHyZqPn2hTH61ZkRoU7dQ2FnN3O/cyqdIE
	 /T7dddCUGCH6MwcyD0kGgHrsSCt//EKp00aeWtGclQB6cmfesLbZE1CyRs097fL4jbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797343369;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ah2WUcV/qdQIVyDJxeynJ0Snf+O3Kergz2zJvfh8sNI=;
	b=X1dkM8nBT+SGpgFc03WepvDk3de6O/q56ERYSoo6QiNtYrmInWLmuaCrBDcrxSm51tBT
	 VTNiw1yPj2c0FSiYbAHtKb9172nOrmaf5AMpjs7RvhxWFuOxXGYP3JT8qWzEI79KvX28n
	 pqqUNTa1spvNCAS3jU4nU0WSFvKqozwXxKPS+jZ43tVTq2udHrBpuCskdPKL2VYqVj9gx
	 ankhyopnvGvBx7lOo3lcNuyi3KUGzGEWDUXy3MHtZHzlj8rHHEA0ubjSUDEuPE4DGtNAD
	 NDWI59CJsQ5ONUeOZ92u7jwAgD+0Ppxmity5Xt9dSsoAGLF2GWbrVadbDIu0aKzg84w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797343369;
	bh=Ah2WUcV/qdQIVyDJxeynJ0Snf+O3Kergz2zJvfh8sNI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pd9p7yDGFktrcLywhnzD66s+ihGYZcNOc/tgxMXhYlASyxyUBUI/oL4nXN/vED+6N
	 qCXPwmKXnREI5xBnbhEeAG1OF11DGiQgL03OjNWA+dpVq8lXG4grCFwcXkvuR8EKxu
	 qdhOoeet/qxcdeN7x9oF3SEq/SkVosqE9Hq8KXdpIYj9t6TspI5mk1SN44oQj831Kv
	 LDAodbfFZvHXpHZX3bIroa0Z5eICwGNUr6OrmujhN8Sprid2JY40oxFxE4tjFvi1Au
	 SXPMAJqqmAxu1XviDAKTHZFBKgNUoOi3/6aS2AnMGg55KwdT0wTenzvYtKe644y1s3
	 mDnCuN0LtS9Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 178F840AE5;
	Tue, 15 Dec 2026 14:02:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 11B33F3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:02:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EC0A180D5A
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:02:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 383-yfe-L4zu for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:02:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5E5A480CDA
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZUVENCX3
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5E5A480CDA
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:02:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 94C44401D3;
 Tue, 15 Dec 2026 14:02:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21841F00936;
 Tue, 15 Dec 2026 14:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797343366;
 bh=Ah2WUcV/qdQIVyDJxeynJ0Snf+O3Kergz2zJvfh8sNI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=ZUVENCX3/xJzz5ruGGaMn9qMqfQkKaAN+67Jz08OTIevSO2r87hbpe4oSLeVS1ypn
 xI4vDxLjGjSu/+CkFKGOqYl85teRWcRnVO2JI48hX7u7KUe4BU/gJUMad+/G3Jlb4M
 xr1svrzajf7QyG8wF+YMpKhob07y0tU8PwsAHDZ2kRkMGBOF0Ap4tH2/53cMIF/ims
 QeakHA+0Ie5BFv8ftJXJDt9ye5NrvWDSSWzPt1G9+rrWEWMKjC78LLwyR0iQNF7cMX
 X2vNtlS+RoQ4nbJOr0F8KqGZ38zVyqzfY9OsRKNtOKVIYB5fqhBsLM+Y2W0Z61FZep
 DVatY31aB41zQ==
Date: Tue, 15 Dec 2026 14:02:43 +0000
From: Yixun Lan <dlan@kernel.org>
To: Julien Stephan <jstephan@baylibre.com>
Cc: E Shattow <e@freeshell.de>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Lukasz Majewski <lukma@nabladev.com>,
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>
Subject: Re: [PATCH v3 5/6] riscv: dts: spacemit: k3: add com260/pico-itx UFS
 host controller
Message-ID: <20261215140243-GKC253862@kernel.org>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-5-5623243c47e6@baylibre.com>
 <20261211111231-GKD230918@kernel.org>
 <CAEHHSvZVzubDsWmJKQThS2N03coXKaGDtzGfuxRfpp6=JQUUsA@mail.gmail.com>
 <20261211215628-GKB233071@kernel.org>
 <796b5212-bc8a-4216-9d76-ebfb2739d832@freeshell.de>
 <20261213053337-GKA253862@kernel.org>
 <CAEHHSvbhU+fumHDShtxmh2X64D5kVx0xvOXXuGP3cFGBwpKUeA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEHHSvbhU+fumHDShtxmh2X64D5kVx0xvOXXuGP3cFGBwpKUeA@mail.gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 14:21 Tue 15 Dec     , Julien Stephan wrote:
> Le dim. 13 déc. 2026 à 06:33, Yixun Lan <dlan@kernel.org> a écrit :
> 
..
> Hi E Shattow and Yixun,
> 
> Thank you both for the feedback.
> 
> Yixun, if it's works for you, I am not going to do a new version.
> There are only a few trailers to retrieve. I guess you can collect
> them while applying?
> 
Sure, I will handle them..

-- 
Yixun Lan (dlan)
