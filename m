Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420B1606A334
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 20:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=syqCuZmz;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=eI1B9MBE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C5ECB40A74;
	Tue, 22 Dec 2026 20:01:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jC7lvyWe9YoT; Tue, 22 Dec 2026 20:01:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 59F45406F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969665;
	b=heTlBI/qOq50X8XkA24we5mMDYq1WxgpcisMHLxP7qFE0+Fe47xmtmE4BPeGdqvhX1XT
	 6qpL7WovlD0m+7PVKw5gJ/2n1Gqyz7nD4BAcdDPnQh5QZUW7Gte/ZBUX+CWEKbREHMZHd
	 1c97590hLZdmyMD4V1ms3FyZdZWmM6da/wl5FW+smfbLueogKyxZ7ooHc/FnSOCexmY+0
	 GmqkYWU4T23TUAlpJ8spyP+YyhUagImzFCWC2yEfF7A9LoHVQ/p694i8e8coYF1fZDZfl
	 ytE0YwkOcyB2Qo4F42grcLw4WgYGm5qzKrgwfKUXHKYplRMQnBm2nNRL2hwLd8TEhhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=a8c6wPm4CvtU8e2S4xJ4u9Pn89ISaQCeyAOLTmBDtnY=;
	b=AHM/lCF86teCsF6a+9XkHAsKPDh6NyDsJq4NkEns6xuZWa0FycKW92MuivuTnP5Rmw3+
	 VfuJoKr0CVFLC9qZDtvsTNNM+R3lxy7caNeUOMJzc1lUVw2/EpAb3v7BkVaR8Ms7IG+Jc
	 ef4TyPly//PjQXUPnFEJNFOPeXcoLgs/jAoh3Hl7Y8nocrnt+27OLwqe506NST8fpFAX+
	 C8DU9HIt4DGfSdsJZGGN6xBjwvI7IJLP0lz6onK83vlTz4gtLclPGZqo5g0tUSU1y2PKo
	 nSnTJ20X98/LZMwTqOoHE8NAWjnHQB23asdJyhTIIe3jXpMLhTxRUuTLOlbFhMDmb6w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969665;
	bh=a8c6wPm4CvtU8e2S4xJ4u9Pn89ISaQCeyAOLTmBDtnY=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=syqCuZmzI7XZVT7+HvrB0xiYPdCjLYvKO4iEyRP8+IbWeFINdgbRk56iAOBig5gD6
	 kTtkwinnLj1tSjCHgXSQNHmS6/sLifu/WXHuC6VRTM6ZfyukGCsJnoW3eTEOxApCA8
	 SLqkB0KlXmMZ3YabvF1ARYe8gUtzNCffAm5g+WmE6lpNnLtIMAMbbXM9OaMlldZ2F2
	 VKaRlynqXneM6KSXOSxrYhtacjwyFALTQBoDoLjyzAAs8gBY4A1eeFoQKMZTvToPZl
	 //XM/MmHj1RvowS+3hy6KUdSK9gswYtssd2G4sR232d/+tz8bD0UUrexNCAiSYB/TR
	 y7VQMBzGovhiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59F45406F5;
	Tue, 22 Dec 2026 20:01:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E37E935E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:01:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C8A2A400FF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:01:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pkUK-2k_C6Y1 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 20:01:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3130A40098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=212.227.15.19
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de
 header.a=rsa-sha256 header.s=s31663417 header.b=eI1B9MBE
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3130A40098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:01:01 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797969659; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:jrcND2FMlI60LZhlxsLSdhjFBnUr
 cIZPyeLAi9j7o77/WnBNLhYnqwluREzGiwaXKYk649HS7MKtlg/C5aYlEjVWr5krzXf6MpS7k8G
 I/e4Aik1m0moiJPUF41hk4HKvzcT4SnHEz3hiuilvkrZHr4al7Ha69NGqnsYWOsIzoGB9gTvftV
 O28feBEr+eDZaosep8ed+e/Vz4tpvZ5MwIlUBcynirWG0iUTXyI6tzo6hr3l3CHCq/QIMkRHcQV
 rqC0079mp66GiutBOaWkdIi1IKKw64kpgZGal2cd3mAWPZcV5tQrPg8g69Xg6+MoZNUV8kjYcEg
 03k27nddUJZf7Q==;
Message-Instance: m=1; h=sha256: +nz28ow+i1ym/mBNNBASmtvQIR2eYlWYKJhrDTF+MDg=:
 hogf08d665yhKAAGvqi3k+MLYJ+zx5BP/vd/TTFXyzg=, sha512:
 n7G8shPe/WEt2YzHGn+FLcLm9e6v5oEpMHcPidaVPuZH/+RbVa7xQmO5vZaflwobLRQtaVWuaQa4QPJLSFe6zA==:
 cSkYnxpzP/O1NYbTnbolocYW97z7/NNodo/3th5tYgch3HHgqL7rEPyOc7OvfZ7anUdpH5ZFsi1PvkvxgrLv4Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797969659; x=1798574459; i=xypron.glpk@gmx.de;
 bh=a8c6wPm4CvtU8e2S4xJ4u9Pn89ISaQCeyAOLTmBDtnY=;
 h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=eI1B9MBEIzpaTl9O2Zkj7xPC69YwxKCfzovPWLSkOVVUZcGepTbDy4Y50yRFH9Ay
 9bm8qbPn2plG+zS9XiiUrldCkBt3lMxnN8ICDPf8AtaP18uHOCATVPeewLHswo1DF
 4TT8Lgp1kUVgGGcQrpKmWl7m3Au9Ed2aLo9fmmaGyrzYJ6EKwBJ+dWmt7miCwkwy6
 /lTLklCfZpOhlVdnNI0+abRok+SQJBCxTl01L92r+lecGeesEBgh17foliBNhtu6k
 +GhLMQCACMXXX3KWLsG2n5qTsN0fbzDP583ot6kldcL5qAtZLTWnUKnHCgc7DMbOL
 0PKQWnPJZUI91MvR4w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MS3mz-1xmOTQ0LGt-00JqeR; Tue, 22
 Dec 2026 21:00:59 +0100
Date: Tue, 22 Dec 2026 21:00:55 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Frieder Schrempf <frieder.schrempf@kontron.com>
CC: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Alexey Charkov <alchark@flipper.net>, Johan Jonker <jbx6244@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>, Frieder Schrempf <frieder@fris.de>,
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
Subject: Re: [RFC PATCH] boot: fdt: Add firmware ID and version to /chosen
User-Agent: Thunderbird for Android
In-Reply-To: <e8d61a1e-0725-43e4-8c67-901c66acc7bc@kontron.com>
References: <20261222130642.363748-1-frieder@fris.de>
 <3D873483-B0D9-4748-92DF-6E82F2E1DB17@gmx.de>
 <e8d61a1e-0725-43e4-8c67-901c66acc7bc@kontron.com>
Message-ID: <C5677A14-8137-462B-B947-450D2F8772DB@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:pndq5XaolJCrg723ya9eQ8nVRrOpDPnY7HcCsz/FLVYT/hjgn+1
 VjVDl4u2wIFtKusUZ6HuZp6O66JDSowl5zZITwI/6eb+xtTav5y2Zi0z+tIVIbGlAtEJquD
 H0q3mlZYsc2oA9WvvwNASaMmpsd40MX2MikOnZLCrlmCCi2YAE12uu2e8OJtwh9kyvuqEhD
 CHujwzI8KWApowj8CMcsw==
UI-OutboundReport: notjunk:1;M01:P0:/tCp379Kwi4=;kMlM//DYjw9B6Xm8knaQ8mrzmbM
 onJRV9uNPZ/y0V/XACOfz5AH6oJgrgkj1gqLOqaCJ5atgTBtCUonRFuhxVNbnXfGNctjEO+X0
 Rorq7e2XnpcVfoF+ebLsaYfbVcxv1iPiYL1s9nbmhBgSu9smS9xuZo9Bq19bvV2l8prbHNbGM
 ws8A76IyjNsoJZmHJOIJrmyZiJQ6SLnSzAG79YxZ0owElVGp5MKM9I1KUO+7T/ykwubRGa4KB
 fMXljC4kRb4bQ6A8xgOM2ni19lPxCymG1CQTK73DwTra41vZVb4mjfEZp4MU6p3MaqY0ApvR6
 47wEJ6xfV9UPZ1RK6JECUwpzaGQSh1VkjgK+0X22uB2pIMdctHzpydRt3+9XN6bvJNOtjB2a0
 63RsJ0mKH9PFNrb/hqdW0WPNrbtHP6NzHM5/fHHHFdxmjF4bm16gcODmXdll+KYVuWk21Kn1V
 BlRAKEBfYHuyOCe+J/rPXvAX7trku+8QE9iUaRh3q/DFxbFwTljI8cJemqd8bkGnXhndbpnzn
 N7ILJHd5H7iDoZBCrOL2MBtN7q3F7DF1HUj8e2BjJfMcJwW54RRx0M/syQQwI4d9B6tQOqZ8h
 5B/9mWwtdito66tcdnGRxEw6f/WdoAFLVVAWzr+AdgymAa2wxIt82cBTuKuUIJFQWfUQwQ4Fc
 VyyJT/YmDX+3f+fxZGYgYQkDi+gZlegx5WCDZDHOtj+3AZ6LWtyx5/W6OdFx05M8yKlRlaNVv
 iZ93vLKD9L2dmofZpa7ef4Zj5YUNbZhjsRStLDBclK9TDDQgZtix7dd+xdcg64FI81A9Kb0zK
 i4g0DuKN2bzE0T/xkgxCyRZhJ983tFBwREy1rBf1qccU+eDvLN7oyvgqxE20pfd/Xo7L/RsLG
 5GaTr4SFD5UamIiPA+gHdJUfScpNLCa28J86AIhRfSNlrqHQ+E8M6wqtE+xKLqfcoMRCCCsWs
 PFgJJhgcdsbA5x9I2H6wbnWUoFe1A1f/Gq+LmGQ9vaBCX8Li0mwrSNvPiaUggac9mu8n5gnYT
 d1uaBAextlKSBuXyM84Rk21ptBRTbP9drnBvUItypbZRppjK3BT3TB5cz8QW3lFbXbcbbW/ED
 /fi229Y3LeVmXT2K3PDvfeVBcKSwOkllBAod5N0H+NXz0DFLKK1h0PfTfFkcP/pdgLVK4RgtM
 ye6sXdAHbtG0PUq1HnkkwV9xwCGmvP+R0sCYlXD2LdToi58HmgMB6F6ASxBaAAoDcQ8w+fuiC
 V22yN3YIF3rx57N9GkaNaixnSvHuYiQ0oG+te/FJw2yfl+uEmFjEbnBxY8gbLtKIQbSMJ4heE
 vuFQzV6r0kHPS1rLja9X4CaIEmzICzIjrd7pi9gtZt6OxFEl+3Ih/GKwJnWM5VthRN4ClAw3t
 WujHCY/oSi0Tp1/y0aj1u+AYA67eiNKQ3C8I9qNcS2RnEWKaZQh/F4nNeVreNISOSsYC5b9ir
 QbAXZWM7aEtORwkcdVEj3ooV7LqUJ2i4h2lAF8t7bsSDO8d6E1/9SqPlFoEsNnZ/50P85vu4k
 ZETRGmwSd11L8yDww480v8UQGIJy7zVFw0oxVj0AZx+4Wu6DSymH3ygqbBHNK0j/YX+5Mlam3
 TbgNYe58kChVXiqxvK8OehitCRTk5fBzpz3XWO683Eb2p29aVPjx0+uVW2wQNd1get9fSPe7p
 CZH9mtJ0aeLq62SJv92/lbUj9Bhl0iM6EKNrHbeGYXh/+le3ZBiwaueAI4KKuOi9Fp5x6BUkq
 lhCaZ2NeZ2vuS/hdjNmD46XjM7hGVwPxLeYsKoVEnSDZVkvZBoDpqdzoe3hjrKybao9BVh5Z+
 s+DjHxSXQeDfgK5bf2PbEZ5fGy6tLgcoj8adcVQA7Ebxzf/hZnpaofx5Mi1IsjOWyXBPxWO1z
 V4+GiLYTpT3+eTalgFfuL7R8JnsZEA4a9rWPKWQ7iGVsPWV2M0nhHbdER8PAqjZZQV6oIiaNJ
 mMwl4mjaqlVLuD+Pa7wqngbq+qHZu9w4tKc6vablLj4yly9s9/Uocvmgp5wxBDCj6eRL00LTQ
 u1HzoVliz2fb31/M442AYVPTJ88HHtQ4icHvzROkvjJw8MU7OMIii7gM/Xt6RJGejc0/6CnKp
 pFb6MbqGwS92NqfUgUmroAYYEcwIRa1XMRaPSqvFSzwoF0SEOZBNiIlPyRD9r0WdpczuhbyPg
 p6hGs4GZfO7qBrhsyOLbOc1FKfTQTLqLuj8kFsUQ2i13WQRv3t/RilsO0kYV2mtdr5hfCDhnQ
 VnFQzwu0iWUZGnbTjxGCjDy5/mlrAgBRMIukJRSAMi9ScJ9UqMl4wWfCoQefa5nQaQOm/OPWu
 jGqfQ2WPM1CN8bGh9jnXQUOJjSTckRaX+bZCFM/QXxL1l30QRhmZAoqFpktw3glWZEmAS/7yM
 ARPz1m+cdBFATYcOhqTPSFMx+RIdK7WvPMycv7d91DlpoAtINLL+zfvHPB0izH3t0J155uTMD
 wITTnGl6akipd3SLPQoZ3e9/WUv8sQs6kpqexG9cqx++Ga869GlRqLDEWFpAFdDKESSlGERqz
 0XGm+e1DmnABjY7w43HYXRc66L/g1yGyhzm49Rf7nWLqKXwR1utg+VwEBTkgwx0QjPe+stfrD
 8CaXLdgF6Ic5cGAADDhLGhofUj06MM4t19JPcIZQLZ2bnXaGrr7eTY4E7MQTPoIzi7tjfOukd
 USC7HCFq+evRozrPgDnm8cmCitE98Ypw7JubaJzgxi6w1/KHEDH69cef8qRTMqqSCNGJOVquG
 mKlTHIN02lN3lZ97+aCBMQmmS723AnU2EwL944vhnww6kAkQorz/dnthe++IhTm603JScgQ4x
 jHkMSptnltY/I76bnJd5glF/5bM1UOC+ap/uVPr8NfZ86Z8Vu05h54hGk3s3B19QGS+eRXZtc
 2BFHWL8ul4Vg2BrdPZVxkzKbvZguBpjLNB4yLTNXSh09Hqk/lSN0QaSM/bMX25O1wtekmnHza
 pcjKFvDKYqzCwAYptEvdr35JitVLMYLxG89WOR8y4GmVhAov9VOFAdkaQbnJ8dn86E3WSfHqD
 pgI001JRMq3vEA/ixBYu8OIAn6YOSBRrK7H8MbtwZTkXHjkWHmNOWcNiK6NvmjIFHWmjFrmlu
 qQttorJZehaj5CnLt9c2HGFDK2wverwuxZ5tT5E7kpfxHXQHlDlYRfZ7Ck8CLHLxsXYbaoLwT
 68tU1KkcdInOzdunI4GKX8tSKt1wWpP91SZR+I92niWUxe3Ib6uKNs8tMqqlyylguhy0htAvn
 7CdlaTL8dPuKLOWF5mtk9a5igdcXIov3WK5Kxv5+wZBpuHtsVyKe1rOcDFR6ZGCh9cSl0NOeE
 hsKDPEY39sGslEI63UIUnWCIK/QlsjVbgMxiSo6lJFYfq4QV7EJjUsQILQEazZuYtYm6QU8m1
 zBRRN91ilhHMYNBAtwrJibMqNd9dKlX/DGdKaT2MpAo74vSWjstBFExkpEVVZ3uT3ERS1gPu+
 i+VTJPdddv7R++fXY2hRJcAtD1+Tn0Qn/CWpJSmB648aiOLMKBXReRqojvdp5NbnYBrifL+wD
 p9YFEEJzfZd7tXFxPy4K6y01ye/IZ0oFa9EBdBQcdGeLzhowDKo7SkkbLFy+Fwmm2+VZTZz2T
 Ykb8FG1WMgfxn67IPvT6g4Pl8Vwc+TRF0b1J7DJMrccCxa8URTXta8SqYc9U2E8t+1Y6D71X3
 e/r9TQnIIjnYlmrv5/O51sFzujkDOu2ed/wyCVtpXbekqEKNFexKreGqwA8OixLVZvYq9J0j6
 0lAxtK21VbcUloeir+8dOv0m2vyJNhgKlfTK73FnFnwFb0JxIFiRE8EEJiTRLjV9X+dhWcSZh
 IEpfB7KaUyjMgUKfmjQHjIHwWySVPjshzrSUKeiQoZ3/wyv1zP6TZVXzaayyoobt1sJF/dDh+
 wgt2ISJlFAVXg4KhsWmPNGVRMaYDXzUu6Jh43BbE5K6hjHkVWgR3EJY8oWVBxBLNfhf+6vbRp
 tHnXz3E5CWjZ6wIMtrH0oNsVw2fymh3ZQgLzqFVH2J0f/iOPj+OHtGvvdH7uUxiaqca1HTobp
 p/33dk5aVisQ3jhy5w/nse6KYbVdaBnuHJZy17TPbAcjHFP4Zb8XsMaz+U1L4fQhQbrrFsv4s
 ZvmUr0JVxM0maQGWMpH1l3p5v3/VxGp81S9io1/zoep7SVDRAD0GVXevbsG3udsc/Od3Lw/QP
 uSkgxkVLG6k5egXTo3als2U3DfwWQ/cNWInH5y+Q6YglylfmzamW1bVxjVClZmjtmqwo4+Dht
 uMBTxcNFm1lbf/AdV5HZ01KW4JSieLhXKM5PjkVy5smywZS+bR0q7FgU5kJGDV3mb1noFwGfB
 d+9i4MR1tI4AoVqBwKv4Ku5AWOWFSNlw61Uv0r/0+w46mlCQ/5/7sIfoxDp1OoRT9gMD1se0p
 1SGmjT6u1m5jEyumS0GqFPhczqW8+rWHheFjBpVthntpqiKsX7Xs6K3dc+22Zj5F/zHj3AYYU
 63j9GgHy7SLcvqyhjQwKACFGSv6M1dSc999zxP5rSlgLkb5igSK9F3RYz/M8ZuKlKN9wN1ukp
 bEoAMA3YdOlESumsqNSNlG9fzd30Ch6GwAuTd6ALtDuttU/V7J1I3ynmJ0KQTGhD6U5e+nXUg
 Qq2tbmqBwcGZecUBFnN8oY3Hy8I7+24dGIzB6cO4SnSPMdMNs3/xdaBZtaF2jXDfHXXOdtyoL
 oss1/V2aF6W4UuGgmyQceCCy2yq/8p4tcvu73wF6KJU/G0MWtpnvWzcRlZMoVYcUI5d08YmjE
 AUWKiLmlQR+c5HT/FFC580xJnYO1M8HGmiUUFarO7w2nGVnBHQyImraApoaxtSUHdGcC9fw6N
 CKBppTLJ5KHP8+cqeRYRHVwid01Xt5YJUGhcArBknrDALXkJ1xt0SmBsfWFOuyvw6N5J5MFV5
 RKCiYR7MoSmtRxcxsEwBpSZYqC4GcUJ7NUD93PjnC/hzEpRD13zaEKaVxAy8QK1mPdHnudx4j
 1SAKlhdnNayTjba44jbxWnsMpsxLb8bMU+EuysPCw5CkYKgu2V+LCJddnw1G+RRPVDs4HgavE
 oS9es3n5xeIoI9cb6ajH1OFaASQ1CZFq2TshgkcKtnEjGNBm8yZP/fjHyV48JE+LL5ame+J9n
 QdxOty9HUEFQXPUZJpqCEif+a/7e6Bi2JrNM0DIip39U74vowYbHjZdg6Yh//bPZgfNYS1ai/
 c5KriY38qbiym2nEsDLiKkj4REokgp7knI7zWJfTxpqDA2PzLW7ysp/iXA0nuQ8rVDlRc5gne
 wMYfn8BYvVgrYPkH86RIDRcsoUSB2hBV8AlHW8GlZu3jTi/TO1aMSt/1M9BUNM2RNroxRhNSk
 O6ZB4MzdTIg6t2/FD97alyJCPCIWwUvgRjV3Q4ChQhURu9OjljzGKLrNAs2RBQPWyTyyaZM7l
 KOSh4l21w8lP/l9FYmBbAj2aWeValFRin5peHwLZTKcJB7Eyt45lF+TJWzPosNHVu78NRnbkh
 DszqB9hauN0J5cpTQZSHZqvkbmXoUL/ay3gXITyfGjmfvIzgEIcyz4MoQimy9IqrAL4K/Dlwi
 zkfgNrGZTwQLM3H5ftuCA74fKhoirGE+avYu91bISkkMBtbEULQi0PdLvP8kQcdS6a+I0MZad
 Az4B71gWSJX+DNpZgw3ZENIz3JV8J8hB5xAuOC7sB+pe02pkhH2asT8bucrdfW3x4rCkafyjD
 C9tYn34eudZ5YEFWTTAfFBixRi7oTu8WLWjtNcgNUzf99NKBt+F6G9p9vRW40eTYltop8vV3o
 Onr4NKacRfGGwFBI0oYo8OFDdR6qHU3JSzKVsMwnVHkJ0e/XO1b/wnSOW8Bo3vStyx+GvXNhI
 DogT8Zc32UAdtbzcOWt+FHfGBK2BL9W3Wpm7ApOoerBJFAHdzoqSI1iR++sJK7+g38XwzYRfe
 j6wbc9EZQWZTOkwktjg6Tjci+QrDP6STcGf2mwIXR+zu72FLynGHNkxd6eLaJdJoP9uRrmWro
 Q5pROoCd3Hzo68zcS2wA5rWSZMOw+PMHa7J5mDP0PV9Rbivj+rNDevuUlzHi03l52ie9uJ9/X
 68pR5SE3m+crh67BRJPxF5f8xJ+WjVnaaQzl8KtrBX03WRloy3sIjMGSSVd+5INxIXPUsEl9L
 VlVs9/ltuGHiLr35Q/ViFqc+ElToqPRwLSIWXlQ4Ebl3uSijNf2CFrA4d3Yf8x7gkMKJ3cUny
 o+d9/Q7qyTN4Erw/CmoRV7oGLsE/Z7FO0wktiwsmU5oo4VRexlcR5eGCxCtGKV1G1ckJ070el
 WlCUF/hXNVJsqXFWkKpUf1CyGU5hPc/xUhts6XeMjT0Mc3fIrzNsyeWGhzn/JBiLIgZFkbFtK
 VSjLPKK1bnrF2t7PKmdttu1yQWezF2TWsi93+EtqBUUyb1EEb9qn80UtWGr1x6j+v3sE0STvg
 xF9HUH7j+hDJY3WeLZ+w0WyzP4NxMhYus0bO1U1nN3hLjkiU8rDvxNNhyEt8nBsoMbfaiHHik
 DXIT2H9zyBsGxVq2AahGPBQu75KeWDOslalQFDzPEDX3NxULthl6QTFKr1LakA15kbmH33+WP
 Gc07g2S6gCxL7eaXwAoIsRcj6CHkOqT0DtiKG7o2DZM44CD/rzF5mqRMcV+ZELf0ZBQlbFU9d
 QwNuV/Vo98xwWFW+wO6bQs4W1RSx3zrofdOvBsVCVyU7DJduk9P4sup6gOMarsJsctCAV4Vsu
 R3Ie4OGbDhFF5TQUC6pXZXEyzJh2tqJjbLPd6KmjVQyaYRwJFQ658KUNCE9iK4O56jobqr6LF
 JCHTgi/OocmJ6VW/3HdSkUs1EVTQTC5NH26egdQXQOUuoN0s0DMWhypw6NnTEGFl3kmumsXuQ
 46eQfNKKB9RXVokPImVILzJXtgMYAQgQCryZO2GVe0QOImyBCs26S5lYI0b6VkpRlk1B/omt5
 0wJNKMW5jDYUMcvqYhpLb+GdO/IJmTq42h9P2LQbUHVRXsi1d3pdKY8Hw/WVwMnxbkFf27fYr
 0kBUm+HwnJ+urdXqYmzmQeUOw0JXl982AqKWVCVKuY9Idcdfmkr6N5SpO2Uq6Xa7pizxKRvm0
 lozR+yL7J7vye3PNeg7HHeD4Kz34kaod5Avh3NKkBnFsjYO2L3EX1D3IHo9sno3D1Dza4WZIN
 tRhfhs43764fjis3HKC7Xy3D1zzrvAUjeZphjjp3ShehqpxFMfirsQQCBgihDlQQOneMHV4id
 ddSS7j3OtnamEwcbJErnAq3umZ2H1HRXTI/46/hKuyFM1/PwvD/QUYtXn3/ywAh3vdoyvyCsd
 0tH7uOkr0w6PimskRs/FrH2/25Y1BPU/AYt/9GoJgB0m3kyLK9DwDiQWLI+SHOSo8MS3GttuX
 lj8fcDF9o32+pg+iKRAWd2QsESMdhqi1U++LK65X0nZpCemUDXr/sQa59uHys3g8l5yaw+R6d
 zF5JDh
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 22=2E Dezember 2026 20:17:07 MEZ schrieb Frieder Schrempf <frieder=2Esch=
rempf@kontron=2Ecom>:
>On 22=2E12=2E26 19:33, Heinrich Schuchardt wrote:
>> Am 22=2E Dezember 2026 14:06:40 MEZ schrieb Frieder Schrempf <frieder@f=
ris=2Ede>:
>>> From: Frieder Schrempf <frieder=2Eschrempf@kontron=2Ecom>
>>>
>>> The /chosen node tells the OS the U-Boot version (u-boot,version), but
>>> not which firmware release U-Boot is part of=2E A firmware image also
>>> contains components that are built separately from U-Boot, such as TF-=
A,
>>> DDR training and trusted firmware, and a new release of any of them
>>> leaves u-boot,version as it is=2E The OS has no other way to read thei=
r
>>> versions=2E
>>>
>>> An update system needs to know whether the running firmware is the one
>>> an update was built for, and whether it is new enough=2E
>>>
>>> Add the options FDT_CHOSEN_FIRMWARE_ID and FDT_CHOSEN_FIRMWARE_VERSION=
=2E
>>> If set, U-Boot adds them as u-boot,firmware-id and
>>> u-boot,firmware-version to /chosen=2E Both are empty by default, so th=
at
>>> builds which are not part of a firmware release do not claim one=2E
>>>
>>> Tested with the sandbox fdt_test_chosen, with both options set and wit=
h
>>> both empty=2E
>>=20
>> If you are using UEFI, the different updatable software parts should be=
 described in the ESRT table=2E
>>=20
>> Could you, please, elaborate on your use case=2E
>>=20
>
>Thanks! I already wrote a few lines on the use-case below=2E I'm not usin=
g
>UEFI=2E
>
>>=20
>>>
>>> Signed-off-by: Frieder Schrempf <frieder=2Eschrempf@kontron=2Ecom>
>>> Cc: Tom Rini <trini@konsulko=2Ecom>
>>> Cc: Heinrich Schuchardt <xypron=2Eglpk@gmx=2Ede>
>>> Cc: Ilias Apalodimas <ilias=2Eapalodimas@linaro=2Eorg>
>>> ---
>>> Use case: an A/B update system (RAUC) checks before installing a bundl=
e
>>> that the running firmware is the release the bundle was built for (sam=
e
>>> ID) and new enough (SemVer precedence)=2E Firmware built outside a rel=
ease
>>> sets neither option and is reported as unreleased=2E
>>>
>>> Some related existing interfaces which do not fit:
>>>
>>>  - u-boot,version / CONFIG_LOCALVERSION: describes U-Boot only and doe=
s
>>>    not change with the other components of the image=2E
>>>  - The firmware-version node (doc/device-tree-bindings/firmware/
>>>    firmware-version=2Etxt): holds the lowest supported version of
>>>    incoming EFI capsules per image GUID, not the version that is
>>>    running=2E Our boards boot Linux with booti through bootstd and get
>>>    their firmware by other means (factory, uuu, RAUC)=2E
>>>  - SMBIOS: no kernel reads the SMBIOS tables from the DT=2E

There is no SMBIOS information in a device-tree=2E The sentence above is u=
nclear=2E

>
>See here ^^^

SMBIOS and device-tree are both provided by U-Boot=2E

SMBIOS table type 45 (Firmware Inventory Information) is where you should =
describe versions of different firmware parts (like TF-A)=2E The U-Boot ver=
sion is already available in table type 0=2E

SMBIOS is one of the information sources for fwupdmgr=2E

Best regards

Heinrich


>
>>> ---
>>> boot/Kconfig       | 22 ++++++++++++++++++++++
>>> boot/fdt_support=2Ec | 21 +++++++++++++++++++++
>>> test/cmd/fdt=2Ec     | 12 ++++++++++++
>>> 3 files changed, 55 insertions(+)
>>>
>>> diff --git a/boot/Kconfig b/boot/Kconfig
>>> index f251fd3acbe=2E=2E7ad68b30227 100644
>>> --- a/boot/Kconfig
>>> +++ b/boot/Kconfig
>>> @@ -2019,6 +2019,28 @@ config OF_STDOUT_VIA_ALIAS
>>> 	  incorrect when used with device tree as this option does not
>>> 	  exist / should not be used=2E
>>>
>>> +config FDT_CHOSEN_FIRMWARE_ID
>>> +	string "Firmware ID in the device tree's /chosen node"
>>> +	default ""
>>> +	help
>>> +	  Name of the firmware release that this U-Boot is part of, for
>>> +	  example the name of the project that builds and releases the
>>> +	  firmware image with all its components=2E If set, U-Boot adds it a=
s
>>> +	  the "u-boot,firmware-id" property to the /chosen node of the
>>> +	  device tree passed to the OS=2E Leave it empty for builds that are
>>> +	  not part of a release=2E
>>> +
>>> +config FDT_CHOSEN_FIRMWARE_VERSION
>>> +	string "Firmware version in the device tree's /chosen node"
>>> +	default ""
>>> +	help
>>> +	  Version of the firmware release that this U-Boot is part of=2E Unl=
ike
>>> +	  "u-boot,version", it covers the whole firmware image, including
>>> +	  components that are built separately from U-Boot, such as the
>>> +	  secure monitor and other firmware blobs=2E If set, U-Boot adds it =
as
>>> +	  the "u-boot,firmware-version" property to the /chosen node of the
>>> +	  device tree passed to the OS=2E
>>> +
>>> config FDT_FIXUP_PARTITIONS
>>> 	bool "Overwrite MTD partitions in DTS through defined in 'mtdparts'"
>>> 	help
>>> diff --git a/boot/fdt_support=2Ec b/boot/fdt_support=2Ec
>>> index 2941df55996=2E=2Eb5abb563712 100644
>>> --- a/boot/fdt_support=2Ec
>>> +++ b/boot/fdt_support=2Ec
>>> @@ -395,6 +395,27 @@ int fdt_chosen(void *fdt)
>>> 		return err;
>>> 	}
>>>
>>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID) {
>>> +		err =3D fdt_setprop_string(fdt, nodeoffset, "u-boot,firmware-id",
>>> +					 CONFIG_FDT_CHOSEN_FIRMWARE_ID);
>>> +		if (err < 0) {
>>> +			printf("WARNING: could not set u-boot,firmware-id %s=2E\n",
>>> +			       fdt_strerror(err));
>>> +			return err;
>>> +		}
>>> +	}
>>> +
>>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION) {
>>> +		err =3D fdt_setprop_string(fdt, nodeoffset,
>>> +					 "u-boot,firmware-version",
>>> +					 CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
>>> +		if (err < 0) {
>>> +			printf("WARNING: could not set u-boot,firmware-version %s=2E\n",
>>> +			       fdt_strerror(err));
>>> +			return err;
>>> +		}
>>> +	}
>>> +
>>> 	if (CONFIG_IS_ENABLED(GENERATE_SMBIOS_TABLE)) {
>>> 		/* Inject SMBIOS address when we have a valid address=2E
>>> 		* This is useful for systems using booti/bootm instead of bootefi=2E
>>> diff --git a/test/cmd/fdt=2Ec b/test/cmd/fdt=2Ec
>>> index f0b35cc3bb7=2E=2E3813d880fcd 100644
>>> --- a/test/cmd/fdt=2Ec
>>> +++ b/test/cmd/fdt=2Ec
>>> @@ -1297,6 +1297,12 @@ static int fdt_test_chosen(struct unit_test_sta=
te *uts)
>>> 		ut_assert_nextline("\tsmbios3-entrypoint =3D <0x%08x 0x%08x>;",
>>> 				   upper_32_bits(smbiosaddr),
>>> 				   lower_32_bits(smbiosaddr));
>>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION)
>>> +		ut_assert_nextline("\tu-boot,firmware-version =3D \"%s\";",
>>> +				   CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
>>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID)
>>> +		ut_assert_nextline("\tu-boot,firmware-id =3D \"%s\";",
>>> +				   CONFIG_FDT_CHOSEN_FIRMWARE_ID);
>>> 	ut_assert_nextlinen("\tu-boot,version =3D "); /* Ignore the version s=
tring */
>>> 	if (env_bootargs)
>>> 		ut_assert_nextline("\tbootargs =3D \"%s\";", env_bootargs);
>>> @@ -1325,6 +1331,12 @@ static int fdt_test_chosen(struct unit_test_sta=
te *uts)
>>> 		ut_assert_nextline("\tsmbios3-entrypoint =3D <0x%08x 0x%08x>;",
>>> 				   upper_32_bits(smbiosaddr),
>>> 				   lower_32_bits(smbiosaddr));
>>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION)
>>> +		ut_assert_nextline("\tu-boot,firmware-version =3D \"%s\";",
>>> +				   CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
>>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID)
>>> +		ut_assert_nextline("\tu-boot,firmware-id =3D \"%s\";",
>>> +				   CONFIG_FDT_CHOSEN_FIRMWARE_ID);
>>> 	ut_assert_nextlinen("\tu-boot,version =3D "); /* Ignore the version s=
tring */
>>> 	if (env_bootargs)
>>> 		ut_assert_nextline("\tbootargs =3D \"%s\";", env_bootargs);
>>=20
>

